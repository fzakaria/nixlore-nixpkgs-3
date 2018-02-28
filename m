From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: 0.9.12 -> 0.10.0
Date: Wed, 28 Feb 2018 12:50:01 +0000
Message-ID: <35976.c369229534@nixpkgs.nixlore.dev>
In-Reply-To: <35976@nixpkgs.nixlore.dev>
References: <35976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35976#issuecomment-369229534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35976&attempt_id=19811144-e1fe-49ba-a00c-69348f59f74a)

Partial log (click to expand)
```
shrinking /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/lib/prosody/util/hashes.so
shrinking /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/lib/prosody/util/encodings.so
gzipping man pages under /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/lib  /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/bin
patching script interpreter paths in /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0
/nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/bin/.prosodyctl-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/4wiqlf3ycs1yza3x0bki9jvp4llapmh2-lua-5.1.5/bin/lua"
/nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0/bin/.prosody-wrapped: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/4wiqlf3ycs1yza3x0bki9jvp4llapmh2-lua-5.1.5/bin/lua"
checking for references to /build in /nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0...
/nix/store/cyh87bs7ij0fc1851zs5zwky4z3s348s-prosody-0.10.0
```
