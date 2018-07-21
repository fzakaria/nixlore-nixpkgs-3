From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.8.1 -> 1.8.2
Date: Sat, 21 Jul 2018 12:29:02 +0000
Message-ID: <43885.c406793617@nixpkgs.nixlore.dev>
In-Reply-To: <43885@nixpkgs.nixlore.dev>
References: <43885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43885#issuecomment-406793617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43885&attempt_id=0ea4e586-03ea-4cef-a0bb-769920408e55)

Attempted: gopass

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin
shrinking /nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin/bin/gopass
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin/bin
patching script interpreter paths in /nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin
checking for references to /build in /nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin...
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
/nix/store/1bdfpamzk8ynwfilz8bmk7a8z9gcd4c3-gopass-1.8.2-bin
```
