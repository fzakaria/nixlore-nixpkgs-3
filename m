From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: Add support for macOS
Date: Thu, 12 Jul 2018 18:52:46 +0000
Message-ID: <43415.c404614052@nixpkgs.nixlore.dev>
In-Reply-To: <43415@nixpkgs.nixlore.dev>
References: <43415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43415#issuecomment-404614052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43415&attempt_id=73884598-0462-42dd-9972-e4a12446fcbe)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/iq7a2jcsjr6li2h8jqiy3nnl4r9n687v-termite-13/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iq7a2jcsjr6li2h8jqiy3nnl4r9n687v-termite-13/bin
patching script interpreter paths in /nix/store/iq7a2jcsjr6li2h8jqiy3nnl4r9n687v-termite-13
checking for references to /build in /nix/store/iq7a2jcsjr6li2h8jqiy3nnl4r9n687v-termite-13...
shrinking RPATHs of ELF executables and libraries in /nix/store/lyb2fjin82an69z890a8c0fb7w2xj6q2-termite-13-terminfo
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lyb2fjin82an69z890a8c0fb7w2xj6q2-termite-13-terminfo
checking for references to /build in /nix/store/lyb2fjin82an69z890a8c0fb7w2xj6q2-termite-13-terminfo...
/nix/store/iq7a2jcsjr6li2h8jqiy3nnl4r9n687v-termite-13
```
