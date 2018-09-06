From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: 1.8.4 -> 1.10.0
Date: Thu, 06 Sep 2018 17:31:55 +0000
Message-ID: <46171.c419177796@nixpkgs.nixlore.dev>
In-Reply-To: <46171@nixpkgs.nixlore.dev>
References: <46171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46171#issuecomment-419177796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46171&attempt_id=5e3b6782-5ecf-4664-875b-705eea4923e0)

Attempted: tinyproxy

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0
shrinking /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0/bin/tinyproxy
gzipping man pages under /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0/bin
patching script interpreter paths in /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0
checking for references to /build in /nix/store/vbgy1h7f47k0hvmwzpsp4kd8xy6sriah-tinyproxy-1.10.0...
```
