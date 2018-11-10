From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dtkcore: 2.0.9.4 -> 2.0.9.5
Date: Sat, 10 Nov 2018 07:58:45 +0000
Message-ID: <50141.c437566330@nixpkgs.nixlore.dev>
In-Reply-To: <50141@nixpkgs.nixlore.dev>
References: <50141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50141#issuecomment-437566330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50141&attempt_id=80799526-5d68-4489-aad3-2351aa83f94c)

Attempted: deepin.dtkcore

Partial log (click to expand)
```
shrinking /nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5/lib/libdtk-2.0.6/DCore/bin/deepin-os-release
shrinking /nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5/lib/dtk2/dtk-settings
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5/lib
patching script interpreter paths in /nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5
checking for references to /build in /nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5...
wrapping `/nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5/lib/dtk2/dtk-translate.py'...
wrapping `/nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5/lib/dtk2/dtk-license.py'...
postPatchMkspecs
/nix/store/wga8lwanlp6gkmsxi4fnv4vvlg1mmhyj-dtkcore-2.0.9.5
```
