From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter350: 3.50.1 -> 3.50.3; dart: 3.14.1 -> 3.14.3
Date: Mon, 14 Dec 2026 21:05:10 +0000
Message-ID: <599480.c7713862000@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480#issuecomment-7713862000
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599480`
Commit: `a03f9b7793d56bb05a4db79dc546913fa4e9c53a`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- redisinsight

  ❌ 4 packages failed to build:

- twenty
- vikunja
- liberaforms
- vikunja-desktop

  ✅ 59 packages built:

- dart-bin
- dart (dart-source)
- domine
- flutter (flutter350, flutterPackages.stable, flutterPackages-bin.stable, flutterPackages-bin.v3_50)
- hover
- dart_frog_cli
- melos
- pana
- protoc-gen-dart
- mono_repo
- fvm
- cosmic-settings-daemon
- dart-sass
- adw-gtk3
- factoriolab
- materia-theme-transparent
- homer
- gradient-frontend
- peertube
- cleanuparr
- misskey
- n8n
- caelestia-cli
- home-assistant-custom-lovelace-modules.advanced-camera-card
- shopware-cli
- vaultwarden-webvault
- bazarr
- unsure
- tuliprox
- jekyll
- jsonnet
- duplicati
- vscode-runner
- r2modman
- bitwarden-desktop
- voicevox
- caelestia-shell
- glitchtip
- rustdesk-flutter
- fladder
- quartoMinimal
- zammad
- mealie
- webdev
- interstellar
- serverpod_cli
- gitbutler
- jaspr_cli
- quarto
- python314Packages.otter-grader
- rstudio-server
- rstudioServerWrapper
- rstudio
- rstudioWrapper
- gitlab-ee
- gitlab
- quarkdown
- python313Packages.otter-grader
- paperless-ngx

---

twenty
<pre> NX   Running target lingui:extract for project twenty-server and 7 tasks it depends on failed

Failed tasks:

- twenty-server:lingui:extract

Output of 7 successful tasks were not shown. Run with --verbose or --output-style=static to see it.
Hint: run the command with --verbose for more details.

  Run duration:      2m 24s
  Cache:             0/7 hit (0%)
  Critical path:     2m 11s (2 tasks)
  Recoverable time:  3.8s (3% of the run)

  Recommendations:
    - Drastically reduce your run duration by sharing a cache across your team and CI → https://cloud.nx.app/get-started?utm_source=nx-cli&amp;utm_medium=cli&amp;utm_campaign=performance-report&amp;utm_content=remote-cache.
    - Speed up or split the longest tasks on the critical path:
        twenty-ui:build                 1m 33s
        twenty-server:lingui:extract     38.3s</pre>
