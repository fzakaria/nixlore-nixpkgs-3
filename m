From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 08 Jul 2018 03:47:27 +0000
Message-ID: <43160.c403260087@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-403260087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=03f511a2-4592-4c85-9625-f1f456b4dce6)

Attempted: paprefs, pulseaudio

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01/bin/paprefs
shrinking RPATHs of ELF executables and libraries in /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01
shrinking /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01/bin/.paprefs-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01/bin
patching script interpreter paths in /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01
checking for references to /build in /nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01...
/nix/store/c5sil69jpslamz7d80xl23vqjnllqr7m-paprefs-unstable-2018-05-01
/nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0
```
