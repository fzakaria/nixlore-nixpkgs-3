From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.80 -> 0.3.0
Date: Wed, 03 Oct 2018 22:25:45 +0000
Message-ID: <47823.c426824234@nixpkgs.nixlore.dev>
In-Reply-To: <47823@nixpkgs.nixlore.dev>
References: <47823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47823#issuecomment-426824234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47823&attempt_id=5d877284-2ec1-4249-a072-dad0ceb1b4a4)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/lib/elisa/libelisaLib.so.0.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/lib  /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0/bin
patching script interpreter paths in /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0
checking for references to /build in /nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/xm2z3mv0f8r8d886ag083rh604cg8cn1-elisa-0.3.0
```
