From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:19:08 +0000
Message-ID: <41009.c391630144@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391630144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=82848d12-3a3c-470a-a3c7-1d8461249b42)

Attempted: okteta

The following builds were skipped because they don't evaluate on x86_64-linux: renoise

Partial log (click to expand)
```
shrinking /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/lib/libkasten3okteta1gui.so.0.3.1
shrinking /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/lib/qt-5.10/plugins/oktetapart.so
shrinking /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/lib/qt-5.10/plugins/designer/oktetawidgets.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/lib  /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/bin
patching script interpreter paths in /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3
/nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3/bin/struct2osd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/x566ksywp0rwsffk9r379i68r7vry1ql-okteta-17.12.3...
postPatchMkspecs
postPatchMkspecs
```
