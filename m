From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adwaita-qt & qgnomeplatform
Date: Tue, 25 Sep 2018 00:57:20 +0000
Message-ID: <47305.c424172346@nixpkgs.nixlore.dev>
In-Reply-To: <47305@nixpkgs.nixlore.dev>
References: <47305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47305#issuecomment-424172346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47305&attempt_id=ec64e49d-b06a-4d22-a71b-0cde3b41809b)

Attempted: adwaita-qt, qgnomeplatform

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0
shrinking /nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0/lib/qt-5.11/plugins/styles/adwaita.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0/lib
patching script interpreter paths in /nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0
checking for references to /build in /nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0...
postPatchMkspecs
/nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0
/nix/store/0mg19qh5906ri8lj0vjy24jdjmp65z42-qgnomeplatform-0.4
```
