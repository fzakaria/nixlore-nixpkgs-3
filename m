From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adwaita-qt & qgnomeplatform
Date: Tue, 25 Sep 2018 02:30:55 +0000
Message-ID: <47305.c424187058@nixpkgs.nixlore.dev>
In-Reply-To: <47305@nixpkgs.nixlore.dev>
References: <47305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47305#issuecomment-424187058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47305&attempt_id=d2e09ab9-90ec-4ed7-a4a5-c94d09f36a8a)

Attempted: adwaita-qt, qgnomeplatform

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4
shrinking /nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4/lib/qt-5.11/plugins/platformthemes/libqgnomeplatform.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4/lib
patching script interpreter paths in /nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4
checking for references to /build in /nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/hbxsnhlbxda015137kkhf9rzyzz4p606-adwaita-qt-1.0
/nix/store/m9lfa8y7vmlbpsyp5idrcn1a5s018ihj-qgnomeplatform-0.4
```
