From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] {ungoogled-,}chromium,chromedriver: 159.0.8154.58/.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 15:22:47 +0000
Message-ID: <603952.r6413047455@nixpkgs.nixlore.dev>
In-Reply-To: <603952@nixpkgs.nixlore.dev>
References: <603952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603952#pullrequestreview-6413047455
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603952 --additional-package chromium.tests --additional-package ungoogled-chromium.tests`
Commit: `38f29e0fe271da13be569f649abd5fdb58556a1c`

---
### `x86_64-linux`

  ✅ 2 tests built:

- chromium.tests.nixos
- ungoogled-chromium.tests.nixos

  ✅ 25 packages built:

- chromedriver
- chromium
- ungoogled-chromium
- puppeteer-cli
- percollate
- selenium-server-standalone
- google-lighthouse
- mermaid-cli
- html2pdf
- wayback
- gotenberg
- selendroid
- decktape
- undetected-chromedriver
- sharedown
- mermaid-filter
- sitespeed-io
- grafana-kiosk
- flaresolverr
- vivliostyle
- single-file-cli
- vscode-extensions.yzane.markdown-pdf
- tinymediamanager
- vhs
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
