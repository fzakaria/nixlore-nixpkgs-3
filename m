From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: enable all features
Date: Thu, 13 Sep 2018 10:57:35 +0000
Message-ID: <46600.c420967689@nixpkgs.nixlore.dev>
In-Reply-To: <46600@nixpkgs.nixlore.dev>
References: <46600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46600#issuecomment-420967689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46600&attempt_id=b6b2ca96-f8e9-4167-9651-6d0deed2b96f)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g5pcc3crbwrpgswys28mj1i1x6x6vnd8-wolfssl-3.15.3-doc
checking for references to /build in /nix/store/g5pcc3crbwrpgswys28mj1i1x6x6vnd8-wolfssl-3.15.3-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/83j1hiqjr6smi8zfkx707v0nsdqghily-wolfssl-3.15.3-lib
shrinking /nix/store/83j1hiqjr6smi8zfkx707v0nsdqghily-wolfssl-3.15.3-lib/lib/libwolfssl.so.18.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83j1hiqjr6smi8zfkx707v0nsdqghily-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/83j1hiqjr6smi8zfkx707v0nsdqghily-wolfssl-3.15.3-lib
checking for references to /build in /nix/store/83j1hiqjr6smi8zfkx707v0nsdqghily-wolfssl-3.15.3-lib...
/nix/store/nx023z4yx3cw907niqyvrd0y67mzxa71-wolfssl-3.15.3
```
