From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc is not visible
Date: Sun, 13 Aug 2017 13:39:14 +0000
Message-ID: <28234.c322042793@nixpkgs.nixlore.dev>
In-Reply-To: <28234@nixpkgs.nixlore.dev>
References: <28234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28234#issuecomment-322042793
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's intentional.  If you want a developing environment, you probably want `nix-shell -p dep1 dep2`, possibly also with `--pure` (depending on your taste).

These questions are probably not suitable as github issues.  I'd recommend our IRC for more interactive help; otherwise perhaps stackoverflow and the mailing list ([links](https://nixos.org/nixos/community.html)).  You can certainly find lots of howto/tutorial-like text by simple searching...
