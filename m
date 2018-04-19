From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Thu, 19 Apr 2018 02:54:40 +0000
Message-ID: <39131.c382593678@nixpkgs.nixlore.dev>
In-Reply-To: <39131@nixpkgs.nixlore.dev>
References: <39131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39131#issuecomment-382593678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39131&attempt_id=f0f78261-aa03-45c6-bf13-64f4289ba30b)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib/libfreerdp-client2.so.2.0.0
shrinking /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib/libuwac0.so.0.0.1
shrinking /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib/libfreerdp2.so.2.0.0
shrinking /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib/libwinpr-tools2.so.2.0.0
shrinking /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib/libwinpr2.so.2.0.0
gzipping man pages under /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/lib  /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2/bin
patching script interpreter paths in /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2
checking for references to /build in /nix/store/fr8ckqbmbr000nx38vn9qqmlclbskwan-freerdp-2.0.0-rc2...
```
