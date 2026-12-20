From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.9.2 -> 5.9.3
Date: Sun, 20 Dec 2026 14:06:31 +0000
Message-ID: <604492.c7888114076@nixpkgs.nixlore.dev>
In-Reply-To: <604492@nixpkgs.nixlore.dev>
References: <604492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604492#issuecomment-7888114076
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully from an `x86_64-linux` host `pkgsCross.aarch64-multiplatform{-musl,}.zsh`. As for `nixpkgs-review` report, the only seemingly regressions are `python31{3,4}Packages.ha-mcp` and `home-assistant-custom-components.ha_mcp_tools`, which built for me locally.
