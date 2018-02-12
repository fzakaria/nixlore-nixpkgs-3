From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Mon, 12 Feb 2018 20:37:24 +0000
Message-ID: <33708.c365053978@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-365053978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33708&attempt_id=c8263216-dadb-4df7-8696-b482a2bd5821)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/nginx-1.12.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2
shrinking /nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2/bin/nginx
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2/bin
patching script interpreter paths in /nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2
checking for references to /build in /nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2...
/nix/store/j53wj3v8vjh6fpkd1qwbh1s3llhcfm0c-nginx-1.12.2
/nix/store/dilwjma3i6aicbi5gd6a1p3fzk4m9gs1-psol-1.13.35.2
```
