From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: 0.9.14 -> 0.9.15
Date: Sat, 08 Sep 2018 05:19:31 +0000
Message-ID: <46353.c419614177@nixpkgs.nixlore.dev>
In-Reply-To: <46353@nixpkgs.nixlore.dev>
References: <46353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46353#issuecomment-419614177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46353&attempt_id=24b33f66-34fd-4b9d-899e-df6632c4324e)

Attempted: yabause

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15
shrinking /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15/bin/yabause
gzipping man pages under /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15/bin
patching script interpreter paths in /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15
checking for references to /build in /nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15...
postPatchMkspecs
postPatchMkspecs
/nix/store/ch6w3fwbff1klkan0b7l9n7v8z2a825m-yabause-0.9.15
```
