From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.1.80 -> 0.2.0
Date: Wed, 04 Jul 2018 21:52:18 +0000
Message-ID: <43036.c402564008@nixpkgs.nixlore.dev>
In-Reply-To: <43036@nixpkgs.nixlore.dev>
References: <43036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43036#issuecomment-402564008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43036&attempt_id=4976acb3-a20f-447e-881c-5e9e2f6eb724)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0/bin/.elisa-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0/lib  /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0/bin
patching script interpreter paths in /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0
checking for references to /build in /nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/fl2hgh0msvbj6xkfx8smmhq1r54xkkvh-elisa-0.2.0
```
