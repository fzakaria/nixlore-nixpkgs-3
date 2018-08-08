From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.1 -> 2.2.0
Date: Wed, 08 Aug 2018 06:02:52 +0000
Message-ID: <44672.c411295589@nixpkgs.nixlore.dev>
In-Reply-To: <44672@nixpkgs.nixlore.dev>
References: <44672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44672#issuecomment-411295589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44672&attempt_id=abf903db-df03-476f-b3e5-b0644b47bd04)

Attempted: utf8proc

Partial log (click to expand)
```
ln -f -s libutf8proc.so.2.2.0 /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0/lib/libutf8proc.so
ln -f -s libutf8proc.so.2.2.0 /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0/lib/libutf8proc.so.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0
shrinking /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0/lib/libutf8proc.so.2.2.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0/lib
patching script interpreter paths in /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0
checking for references to /build in /nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0...
/nix/store/j8yqspj2hr5h4b00mk62x03zx3w0zzwr-utf8proc-2.2.0
```
