From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubico-piv-tool: 1.6.1 -> 1.6.2
Date: Thu, 20 Sep 2018 05:25:53 +0000
Message-ID: <46929.c423044255@nixpkgs.nixlore.dev>
In-Reply-To: <46929@nixpkgs.nixlore.dev>
References: <46929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46929#issuecomment-423044255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46929&attempt_id=c50554b9-29b0-42be-940f-aed266cf583e)

Attempted: yubico-piv-tool

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2
shrinking /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/lib/libykpiv.so.1.4.4
shrinking /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/lib/libykcs11.so.1.4.4
shrinking /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/bin/yubico-piv-tool
gzipping man pages under /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/lib  /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2/bin
patching script interpreter paths in /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2
checking for references to /build in /nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2...
/nix/store/hynjylicsypsp3a9scp5afp3fahw1ziv-yubico-piv-tool-1.6.2
```
