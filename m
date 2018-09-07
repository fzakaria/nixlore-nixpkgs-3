From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Fri, 07 Sep 2018 01:56:10 +0000
Message-ID: <46257.c419295828@nixpkgs.nixlore.dev>
In-Reply-To: <46257@nixpkgs.nixlore.dev>
References: <46257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46257#issuecomment-419295828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46257&attempt_id=d647cef5-6619-451f-9905-3a85a7165036)

Attempted: libbsd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libbsd-0.9.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1
shrinking /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1/lib/libbsd.so.0.9.1
gzipping man pages under /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1/lib
patching script interpreter paths in /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1
checking for references to /build in /nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1...
/nix/store/ghix5wishwhbiqzkcbxrbd53lg0wgh38-libbsd-0.9.1
```
