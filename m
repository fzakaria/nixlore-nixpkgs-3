From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:42:51 +0000
Message-ID: <35581.c371778135@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371778135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=cb5672d4-5a7b-45ba-8b80-248428b05a58)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v33zk3h4lz0s6s1rmhal8f4vp43766m8-lua5.1-posix-34.0.4/lib
patching script interpreter paths in /nix/store/v33zk3h4lz0s6s1rmhal8f4vp43766m8-lua5.1-posix-34.0.4
checking for references to /build in /nix/store/v33zk3h4lz0s6s1rmhal8f4vp43766m8-lua5.1-posix-34.0.4...
/nix/store/hgq5kimxl6n0v23h2amp2m499a0wa0da-lua5.1-bit32-5.3.0
/nix/store/jr7a9s9pp0gimw0i56lkybmjxybqk9dv-lua5.2-bit32-5.3.0
/nix/store/93as8783ycrc78lxvad61s5ihafhb7n9-lua5.1-bit32-5.3.0
/nix/store/v33zk3h4lz0s6s1rmhal8f4vp43766m8-lua5.1-posix-34.0.4
/nix/store/1l4vhn1ac44mn4whgn3nfknd6ijxkc14-lua5.2-posix-34.0.4
/nix/store/pccjqy05p837ylnsb49zvxqv1lrv3jbj-lua5.1-posix-34.0.4
```
