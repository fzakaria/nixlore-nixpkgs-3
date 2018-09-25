From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.2 -> 9.12.2-P2
Date: Tue, 25 Sep 2018 14:40:13 +0000
Message-ID: <47324.c424370846@nixpkgs.nixlore.dev>
In-Reply-To: <47324@nixpkgs.nixlore.dev>
References: <47324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47324#issuecomment-424370846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47324&attempt_id=234fd319-e6ec-46a4-bdaa-1715a893ebd2)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6z8zfka98n3qak25rg0hhvmfg6ckw18v-bind-9.12.2-P2-dnsutils/bin
patching script interpreter paths in /nix/store/6z8zfka98n3qak25rg0hhvmfg6ckw18v-bind-9.12.2-P2-dnsutils
checking for references to /build in /nix/store/6z8zfka98n3qak25rg0hhvmfg6ckw18v-bind-9.12.2-P2-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/3qhap55cmxfdplr4kbwpwf7iqqq9pd6c-bind-9.12.2-P2-host
shrinking /nix/store/3qhap55cmxfdplr4kbwpwf7iqqq9pd6c-bind-9.12.2-P2-host/bin/host
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qhap55cmxfdplr4kbwpwf7iqqq9pd6c-bind-9.12.2-P2-host/bin
patching script interpreter paths in /nix/store/3qhap55cmxfdplr4kbwpwf7iqqq9pd6c-bind-9.12.2-P2-host
checking for references to /build in /nix/store/3qhap55cmxfdplr4kbwpwf7iqqq9pd6c-bind-9.12.2-P2-host...
/nix/store/ls13bpqiskcw1b625q0w2km4aq8vszba-bind-9.12.2-P2
```
