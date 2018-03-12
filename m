From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxhexeditor: 0.22 -> 0.24
Date: Mon, 12 Mar 2018 07:46:37 +0000
Message-ID: <36832.c372219070@nixpkgs.nixlore.dev>
In-Reply-To: <36832@nixpkgs.nixlore.dev>
References: <36832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36832#issuecomment-372219070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36832&attempt_id=5924752b-4491-4197-b623-f79eb1b962bf)

Attempted: wxhexeditor

Partial log (click to expand)
```
install -D -m 644 locale/tr/wxHexEditor.mo //nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24/share/locale/tr/LC_MESSAGES/wxHexEditor.mo
install -D -m 644 locale/zh_CN/wxHexEditor.mo //nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24/share/locale/zh_CN/LC_MESSAGES/wxHexEditor.mo
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24
shrinking /nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24/bin/wxHexEditor
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24/bin 
patching script interpreter paths in /nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24
checking for references to /tmp/nix-build-wxHexEditor-v0.24.drv-0 in /nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24...
/nix/store/nmfi89iiahw1np0k0d9rfwb508bdkiwx-wxHexEditor-v0.24
```
