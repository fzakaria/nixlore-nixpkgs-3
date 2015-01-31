From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Sat, 31 Jan 2015 07:42:27 +0000
Message-ID: <5966.c72308522@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72308522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `systemPackages` the mime database should be fine thanks to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L126 (which is _not_ done with nix-env).
