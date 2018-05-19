From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nms: init at 0.3.3
Date: Sat, 19 May 2018 21:24:56 +0000
Message-ID: <40707.c390433662@nixpkgs.nixlore.dev>
In-Reply-To: <40707@nixpkgs.nixlore.dev>
References: <40707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40707#issuecomment-390433662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40707&attempt_id=b02247d2-c2f5-4e5b-b710-cf106a2120a2)

Attempted: nms

Partial log (click to expand)
```
install -d /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/share/man/man6
install -m644 nms.6 sneakers.6 /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/share/man/man6
install -d /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/bin
cd bin && install * /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/bin
post-installation fixup
gzipping man pages under /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3/bin
patching script interpreter paths in /nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3
/nix/store/8b049vfmpfkjw5z477hdmlgmhyq5l2yj-nms-0.3.3
```
