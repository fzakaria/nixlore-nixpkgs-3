From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:16:16 +0000
Message-ID: <35581.c371785324@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=5fc0c56c-ad5a-4634-8e8d-df37d0c8a3f5)

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4izqbbif1kxcx810rv7ykhpb956zib78-lua5.1-posix-34.0.4/lib
patching script interpreter paths in /nix/store/4izqbbif1kxcx810rv7ykhpb956zib78-lua5.1-posix-34.0.4
/nix/store/x2w429cr9hhph7sky4gc0nh1d8qv5fjm-lua5.1-bit32-5.3.0
/nix/store/j7x8hlkwcm9grca40sx1nsws7am13hsk-lua5.2-bit32-5.3.0
/nix/store/19cfz2n8bvcadln6yi62a0x4yvh1h0q0-lua5.1-bit32-5.3.0
/nix/store/4izqbbif1kxcx810rv7ykhpb956zib78-lua5.1-posix-34.0.4
/nix/store/zwai3fb7s4km8dwz4hyill16900yf8af-lua5.2-posix-34.0.4
/nix/store/9gl6hndj793dilafg4aphw5s3pliwmpc-lua5.1-posix-34.0.4
```
