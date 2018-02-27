From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] man-pages: 4.14 -> 4.15
Date: Tue, 27 Feb 2018 15:30:22 +0000
Message-ID: <35877.c368917081@nixpkgs.nixlore.dev>
In-Reply-To: <35877@nixpkgs.nixlore.dev>
References: <35877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35877#issuecomment-368917081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35877&attempt_id=f3a102e0-d5c9-4201-8817-4f894c0a8fb1)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash MANDIR=\$\(out\)/share/man
for i in man?; do \
	install -d -m 755 /nix/store/xjkyb5ricg15gcdphps30480cx362ar0-man-pages-4.15/share/man/"$i" || exit $?; \
	install -m 644 "$i"/* /nix/store/xjkyb5ricg15gcdphps30480cx362ar0-man-pages-4.15/share/man/"$i" || exit $?; \
done
post-installation fixup
gzipping man pages under /nix/store/xjkyb5ricg15gcdphps30480cx362ar0-man-pages-4.15/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xjkyb5ricg15gcdphps30480cx362ar0-man-pages-4.15
/nix/store/xjkyb5ricg15gcdphps30480cx362ar0-man-pages-4.15
```
