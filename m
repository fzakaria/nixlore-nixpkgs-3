From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 09:26:21 +0000
Message-ID: <43329.c404104916@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404104916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=a547ac49-d987-49be-a4cf-7d9e29835d78)

Attempted: weechat-matrix-bridge

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10
shrinking /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10/lib/libolm.so
shrinking /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10/lib/cjson.so
shrinking /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10/lib/ffi.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10/lib 
patching script interpreter paths in /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10
checking for references to /tmp/nix-build-weechat-matrix-bridge-2018-01-10.drv-0 in /nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10...
/nix/store/znxvnbs873lsvmn02pdbbrkzyjaa3j5n-weechat-matrix-bridge-2018-01-10
```
