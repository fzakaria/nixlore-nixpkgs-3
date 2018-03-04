From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Sun, 04 Mar 2018 13:30:37 +0000
Message-ID: <36268.c370229553@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370229553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, always using the nix-1.11 code should work 17ee557f9b3ad, but we would lose some things by that (changes by @edolstra and @shlevy).  Any better idea?  Perhaps the builder code could detect the daemon version and decide based on that, as a compromise.
