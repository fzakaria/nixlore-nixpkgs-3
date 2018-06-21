From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.hub: remove go compiler from runtime closure
Date: Thu, 21 Jun 2018 23:10:20 +0000
Message-ID: <42354.c399271415@nixpkgs.nixlore.dev>
In-Reply-To: <42354@nixpkgs.nixlore.dev>
References: <42354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42354#issuecomment-399271415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42354&attempt_id=8c3bd801-b78b-45a4-aac5-594671c36c3d)

Attempted: gitAndTools.hub

Partial log (click to expand)
```
gzipping man pages under /nix/store/p79igkcsjzr2xd94g37k6qw64milynr5-hub-2.4.0-bin/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p79igkcsjzr2xd94g37k6qw64milynr5-hub-2.4.0-bin/bin
patching script interpreter paths in /nix/store/p79igkcsjzr2xd94g37k6qw64milynr5-hub-2.4.0-bin
checking for references to /build in /nix/store/p79igkcsjzr2xd94g37k6qw64milynr5-hub-2.4.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/8rd4whzfgzzs9i2vpv2l9amd4hwfmc6q-hub-2.4.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8rd4whzfgzzs9i2vpv2l9amd4hwfmc6q-hub-2.4.0
checking for references to /build in /nix/store/8rd4whzfgzzs9i2vpv2l9amd4hwfmc6q-hub-2.4.0...
/nix/store/p79igkcsjzr2xd94g37k6qw64milynr5-hub-2.4.0-bin
```
