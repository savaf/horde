#!/usr/bin/env bash
# Optional. Board V shows cost, tokens and plan limits for Claude Code agents. Claude Code only hands that to its
# statusLine script, so this snippet saves it, one small JSON per session, where the `tabs-stats` mod reads it:
#
#   ~/.cache/claude-session-stats/<session id>.json
#
# Paste the block below at the end of your statusLine script, where `$input` holds the JSON that Claude Code
# sends on stdin (input="$(cat)"). Best effort: if it fails, the status line still prints. Needs jq.
# Without it the layout works and just shows no numbers.

sid="$(printf '%s' "${input}" | jq -r '.session_id // empty' 2>/dev/null)"
if [[ -n "${sid}" ]]; then
  stats_dir="${XDG_CACHE_HOME:-${HOME}/.cache}/claude-session-stats"
  # The account label on the board's chips: the config folder's name, "Personal" for the default one.
  account="$(basename "${CLAUDE_CONFIG_DIR:-${HOME}/.claude}")"
  [[ "${account}" == ".claude" ]] && account="Personal"
  if mkdir -p "${stats_dir}" 2>/dev/null; then
    printf '%s' "${input}" | jq -c --arg account "${account}" '
      def pct: if . == null then "" else (floor | tostring) end;
      { cost: (.cost.total_cost_usd // 0),
        input: (.context_window.total_input_tokens // 0),
        output: (.context_window.total_output_tokens // 0),
        ctx: (.context_window.used_percentage // null),
        model: (.model.display_name // null),
        added: (.cost.total_lines_added // 0),
        account: $account,
        five: (.rate_limits.five_hour.used_percentage | pct),
        week: (.rate_limits.seven_day.used_percentage | pct),
        reset: ((.rate_limits.five_hour.resets_at // "") | tostring) }' \
      >"${stats_dir}/${sid}.tmp" 2>/dev/null \
      && mv -f "${stats_dir}/${sid}.tmp" "${stats_dir}/${sid}.json" 2>/dev/null
  fi
fi
