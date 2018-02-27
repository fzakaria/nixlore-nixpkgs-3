From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: 5.4.0 -> 5.6.0
Date: Tue, 27 Feb 2018 02:43:35 +0000
Message-ID: <35703.c368727729@nixpkgs.nixlore.dev>
In-Reply-To: <35703@nixpkgs.nixlore.dev>
References: <35703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35703#issuecomment-368727729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35703&attempt_id=54f28877-07f7-4266-9013-255c88666390)

Partial log (click to expand)
```
-- Installing: /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/lib/libtidy.dylib
-- Installing: /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/bin/tidy
-- Installing: /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/share/man/man1/tidy.1
-- Installing: /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/lib/pkgconfig/tidy.pc
post-installation fixup
gzipping man pages under /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/lib  /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0/bin
patching script interpreter paths in /nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0
/nix/store/gylgssygyz2xdd0wdjaljyfh72rja6sg-html-tidy-5.6.0
```
