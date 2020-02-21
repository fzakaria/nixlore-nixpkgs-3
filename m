From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfido2: build only Linux
Date: Fri, 21 Feb 2020 12:15:26 +0000
Message-ID: <80710.r362589563@nixpkgs.nixlore.dev>
In-Reply-To: <80710@nixpkgs.nixlore.dev>
References: <80710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80710#pullrequestreview-362589563
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Currently `nix-build -A libfido2` on `x86_64-darwin` fails with `Package ‘systemd-242’ in pkgs/os-specific/linux/systemd/default.nix:220 is not supported on ‘x86_64-darwin’, refusing to evaluate`, setting `meta.platforms` here makes its unsupported status transparent.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
