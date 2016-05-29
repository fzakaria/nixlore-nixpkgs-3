From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build inkscape on osx
Date: Sun, 29 May 2016 07:06:59 +0000
Message-ID: <15768.c222346294@nixpkgs.nixlore.dev>
In-Reply-To: <15768@nixpkgs.nixlore.dev>
References: <15768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15768#issuecomment-222346294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't/shouldn't modify `/nix/store/**`. You can copy that or use git to get a nixpkgs tree, and then apply the patch. Some steps from http://nixos.org/nixpkgs/manual/#chap-quick-start might be useful if you don't know about them. (It's better to use the manuals than the wiki.)
