From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Mon, 30 Jan 2017 10:50:08 +0000
Message-ID: <22259.c276032025@nixpkgs.nixlore.dev>
In-Reply-To: <22259@nixpkgs.nixlore.dev>
References: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259#issuecomment-276032025
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know of no universal way of "merging" two attrsets that would satisfy everyone.  I personally think it would perhaps be better to keep this explicit or configurable, as nixpkgs configuration commonly contains even functions...
