From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.23.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Sat, 31 Oct 2026 19:21:44 +0000
Message-ID: <574920.c6548025594@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-6548025594
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031192144.lM9d9fcCyYqLnZOA6fxa0rb8973LFZeUk8AkwPkrWJ8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 574920`
Commit: [`b3d3030b627c5cfd4427f8e982e79998942fedae`](https://github.com/NixOS/nixpkgs/commit/b3d3030b627c5cfd4427f8e982e79998942fedae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3d3030b627c5cfd4427f8e982e79998942fedae..pull/574920/head))
Merge: [`9da09e9eb53997ca8d9069e2358da4ba4d62e50b`](https://github.com/NixOS/nixpkgs/commit/9da09e9eb53997ca8d9069e2358da4ba4d62e50b)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/41233046375/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 27 packages built:

- bulwark
- bulwark-plugins.birthdays
- bulwark-plugins.calendar-agenda
- bulwark-plugins.email-stats
- bulwark-plugins.email-to-task
- bulwark-plugins.external-link-warning
- bulwark-plugins.external-mail-warning
- bulwark-plugins.external-recipient-warning
- bulwark-plugins.gravatar
- bulwark-plugins.impersonation-notice
- bulwark-plugins.jitsi-meet
- bulwark-plugins.nextcloud
- bulwark-plugins.outlook-style-headers
- bulwark-plugins.paperless
- bulwark-plugins.parcels
- bulwark-plugins.pgp-true-end-to-end
- bulwark-plugins.quarantine-release
- bulwark-plugins.quick-notes
- bulwark-plugins.reply-all-guardrail
- bulwark-plugins.smime
- bulwark-plugins.spam-score
- bulwark-plugins.team-inbox
- bulwark-plugins.timezones
- bulwark-plugins.translate
- bulwark-themes.bolt
- bulwark-plugins.ai-assistant
- bulwark-plugins.auto-tag

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 27 packages built:

- bulwark
- bulwark-plugins.birthdays
- bulwark-plugins.calendar-agenda
- bulwark-plugins.email-stats
- bulwark-plugins.email-to-task
- bulwark-plugins.external-link-warning
- bulwark-plugins.external-mail-warning
- bulwark-plugins.external-recipient-warning
- bulwark-plugins.gravatar
- bulwark-plugins.impersonation-notice
- bulwark-plugins.jitsi-meet
- bulwark-plugins.nextcloud
- bulwark-plugins.outlook-style-headers
- bulwark-plugins.paperless
- bulwark-plugins.parcels
- bulwark-plugins.pgp-true-end-to-end
- bulwark-plugins.quarantine-release
- bulwark-plugins.quick-notes
- bulwark-plugins.reply-all-guardrail
- bulwark-plugins.smime
- bulwark-plugins.spam-score
- bulwark-plugins.team-inbox
- bulwark-plugins.timezones
- bulwark-plugins.translate
- bulwark-themes.bolt
- bulwark-plugins.auto-tag
- bulwark-plugins.ai-assistant

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 27 packages built:

- bulwark
- bulwark-plugins.ai-assistant
- bulwark-plugins.auto-tag
- bulwark-plugins.birthdays
- bulwark-plugins.calendar-agenda
- bulwark-plugins.email-stats
- bulwark-plugins.email-to-task
- bulwark-plugins.external-link-warning
- bulwark-plugins.external-mail-warning
- bulwark-plugins.external-recipient-warning
- bulwark-plugins.gravatar
- bulwark-plugins.impersonation-notice
- bulwark-plugins.jitsi-meet
- bulwark-plugins.nextcloud
- bulwark-plugins.outlook-style-headers
- bulwark-plugins.paperless
- bulwark-plugins.parcels
- bulwark-plugins.pgp-true-end-to-end
- bulwark-plugins.quarantine-release
- bulwark-plugins.quick-notes
- bulwark-plugins.reply-all-guardrail
- bulwark-plugins.smime
- bulwark-plugins.spam-score
- bulwark-plugins.team-inbox
- bulwark-plugins.timezones
- bulwark-plugins.translate
- bulwark-themes.bolt
