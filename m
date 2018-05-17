From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlar: init at 2018-01-07
Date: Thu, 17 May 2018 20:14:21 +0000
Message-ID: <40702.c389995634@nixpkgs.nixlore.dev>
In-Reply-To: <40702@nixpkgs.nixlore.dev>
References: <40702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40702#issuecomment-389995634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40702&attempt_id=9b0f8ae5-22b5-438d-98c3-dc0c3172434c)

Attempted: sqlar

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07
shrinking /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07/bin/sqlarfs
shrinking /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07/bin/sqlar
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07/bin
patching script interpreter paths in /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07
checking for references to /build in /nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07...
/nix/store/31xsqsnmfbvw5rvpcy10aac8h37fx1zh-sqlar-2018-01-07
```
