From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.2.80 -> 0.3.0
Date: Wed, 03 Oct 2018 22:25:41 +0000
Message-ID: <47823.c426824225@nixpkgs.nixlore.dev>
In-Reply-To: <47823@nixpkgs.nixlore.dev>
References: <47823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47823#issuecomment-426824225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47823&attempt_id=9a28a89a-310a-4c47-b495-573a1f76cccf)

Attempted: elisa

Partial log (click to expand)
```
shrinking /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/lib/qt-5.11/plugins/kcms/kcm_elisa_local_file.so
shrinking /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/lib/qt-5.11/qml/org/kde/elisa/libelisaqmlplugin.so
shrinking /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/lib/elisa/libelisaLib.so.0.1
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/lib  /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0/bin
patching script interpreter paths in /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0
checking for references to /build in /nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/1wq94cpddnccki2nxzhpcw4d4hykjv2z-elisa-0.3.0
```
