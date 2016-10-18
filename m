From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Tue, 18 Oct 2016 20:49:56 +0000
Message-ID: <17631.c254635269@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-254635269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the manual it seems that the bash-curl method is far the easiest way to get nix onto a Linux or Darwin machine: http://nixos.org/nix/manual/#ch-installing-binary I'd think in that case it's enough to perform upgrades of nix itself by `nix-env` and this PR would seem a good suggestion (perhaps after extending by a note that the way might not be suitable in all cases).
