From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ungoogled-,}chromium,chromedriver: 159.0.8154.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 01:56:59 +0000
Message-ID: <604000.r6403482716@nixpkgs.nixlore.dev>
In-Reply-To: <604000@nixpkgs.nixlore.dev>
References: <604000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604000#pullrequestreview-6403482716
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604000 --additional-package ungoogled-chromium.tests --additional-package chromium.tests --skip-package sitespeed-io`
Commit: `c9b390f6661d679585180d2722ad03adf9a46702`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tinymediamanager

  ✅ 2 tests built:

- ungoogled-chromium.tests.nixos
- chromium.tests.nixos

  ✅ 22 packages built:

- selendroid
- html2pdf
- single-file-cli
- mermaid-cli
- vivliostyle
- wayback
- selenium-server-standalone
- grafana-kiosk
- chromedriver
- ungoogled-chromium
- google-lighthouse
- decktape
- puppeteer-cli
- chromium
- undetected-chromedriver
- mermaid-filter
- percollate
- vscode-extensions.yzane.markdown-pdf
- flaresolverr
- gotenberg
- sharedown
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
