From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: 2.32 -> 2.32.1
Date: Tue, 17 Jul 2018 02:29:27 +0000
Message-ID: <43646.c405439630@nixpkgs.nixlore.dev>
In-Reply-To: <43646@nixpkgs.nixlore.dev>
References: <43646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43646#issuecomment-405439630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43646&attempt_id=cfa14bc5-f40b-4133-aa2a-b2b042d5407b)

Attempted: utillinux

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/jqvdpzsmpm5vjxq70z6wi7l3y33z51dq-util-linux-2.32.1/lib
patching script interpreter paths in /nix/store/jqvdpzsmpm5vjxq70z6wi7l3y33z51dq-util-linux-2.32.1
/nix/store/jqvdpzsmpm5vjxq70z6wi7l3y33z51dq-util-linux-2.32.1/share/doc/util-linux/getopt/getopt-parse.bash: interpreter directive changed from "/bin/bash" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jqvdpzsmpm5vjxq70z6wi7l3y33z51dq-util-linux-2.32.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/2k7zvpak6pscl0r73c66kzapw35wbmvh-util-linux-2.32.1-man
gzipping man pages under /nix/store/2k7zvpak6pscl0r73c66kzapw35wbmvh-util-linux-2.32.1-man/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2k7zvpak6pscl0r73c66kzapw35wbmvh-util-linux-2.32.1-man
checking for references to /build in /nix/store/2k7zvpak6pscl0r73c66kzapw35wbmvh-util-linux-2.32.1-man...
/nix/store/4h8vnd434irpc74rdb6dg3v2s2bk4by8-util-linux-2.32.1-bin
```
