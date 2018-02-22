From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: init at 0.1.2
Date: Thu, 22 Feb 2018 13:52:36 +0000
Message-ID: <35329.c367686959@nixpkgs.nixlore.dev>
In-Reply-To: <35329@nixpkgs.nixlore.dev>
References: <35329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35329#issuecomment-367686959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35329&attempt_id=fba31a48-6603-4bdf-841a-34d31364f4df)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2
shrinking /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2/bin/sit
shrinking /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2/bin/sit-web
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2/bin
patching script interpreter paths in /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2
checking for references to /build in /nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2...
/nix/store/ql208giicydlrq9k0fxzil3jn8i3f0kv-sit-0.1.2
```
