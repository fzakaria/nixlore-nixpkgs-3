From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: 6.4.5 -> 6.6.3
Date: Tue, 27 Feb 2018 03:14:37 +0000
Message-ID: <35714.c368733078@nixpkgs.nixlore.dev>
In-Reply-To: <35714@nixpkgs.nixlore.dev>
References: <35714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35714#issuecomment-368733078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35714&attempt_id=d55772d6-c471-47a1-9ead-e1be788afcd9)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqp1bc9kxrs4gbgkwxa4vpwbiqv5q70v-frostwire-6.6.3/bin
patching script interpreter paths in /nix/store/cqp1bc9kxrs4gbgkwxa4vpwbiqv5q70v-frostwire-6.6.3
/nix/store/cqp1bc9kxrs4gbgkwxa4vpwbiqv5q70v-frostwire-6.6.3/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/cqp1bc9kxrs4gbgkwxa4vpwbiqv5q70v-frostwire-6.6.3
```
