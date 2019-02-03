From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: account for mount points & devices with spaces & tabs in the name
Date: Sun, 03 Feb 2019 12:19:24 +0000
Message-ID: <50234.c460046681@nixpkgs.nixlore.dev>
In-Reply-To: <50234@nixpkgs.nixlore.dev>
References: <50234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50234#issuecomment-460046681
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That gives the same error. Even if I add `perlPackages.FileSlurp` to my environment.

@timokau This is how I run it:

$ nix-shell -p perl perlPackages.FileSlurp
[nix-shell:~/nixpkgs]$ perl ~/nixpkgs/nixos/modules/installer/tools/nixos-generate-config.pl --show-hardware-config
