From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] {ungoogled-,}chromium,chromedriver: 159.0.8154.58/.107 -> 159.0.8154.112
Date: Fri, 18 Dec 2026 15:32:34 +0000
Message-ID: <603951.r6413211558@nixpkgs.nixlore.dev>
In-Reply-To: <603951@nixpkgs.nixlore.dev>
References: <603951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603951#pullrequestreview-6413211558
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A stable -A ungoogled nixos/tests/chromium.nix
/nix/store/mzd2b6hb9vc6fw32f2ylznj23in5sh02-vm-test-run-chromium-stable
/nix/store/h8bj29p85v1j9hxq4hcvdk7m2x16zxc7-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603951`
Commit: `b5c41db52b408b7abd223ff40c814e5074ca2637`

---
### `x86_64-linux`

  ✅ 25 packages built:

- chromium
- chromedriver
- html2pdf
- ungoogled-chromium
- grafana-kiosk
- percollate
- mermaid-cli
- single-file-cli
- wayback
- undetected-chromedriver
- repath-studio
- puppeteer-cli
- decktape
- sitespeed-io
- aws-azure-login
- gotenberg
- google-lighthouse
- vhs
- selenium-server-standalone
- selendroid
- sharedown
- vscode-extensions.yzane.markdown-pdf
- flaresolverr
- mermaid-filter
- authentik

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
