From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Fix mpv 0.29.0 on macOS and disable OpenAL
Date: Fri, 03 Aug 2018 05:41:13 +0000
Message-ID: <44368.c410150243@nixpkgs.nixlore.dev>
In-Reply-To: <44368@nixpkgs.nixlore.dev>
References: <44368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44368#issuecomment-410150243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44368&attempt_id=cfc5a465-209e-424b-9c74-c4848687e02e)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0
shrinking /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0/lib  /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0
checking for references to /build in /nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0...
/nix/store/ji78g2vabwbcnig33kl33mdh7rzmihcz-mpv-0.29.0
```
