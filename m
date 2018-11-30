From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 02:52:18 +0000
Message-ID: <47678.c443072832@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443072832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=1a2e89da-f342-461b-b0fc-0394f56a0242)

Attempted: xcbuild

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/224dlfp1pw63c4n530i4dcl7pss6r6s7-xcbuild-0.1.2-pre/lib  /nix/store/224dlfp1pw63c4n530i4dcl7pss6r6s7-xcbuild-0.1.2-pre/bin
patching script interpreter paths in /nix/store/224dlfp1pw63c4n530i4dcl7pss6r6s7-xcbuild-0.1.2-pre
checking for references to /build/ in /nix/store/224dlfp1pw63c4n530i4dcl7pss6r6s7-xcbuild-0.1.2-pre...
building '/nix/store/351skal78ljhp9xq5prns6vv0pm5j1bf-Platforms.drv'...
building '/nix/store/krnx7xgyvip3idf7ci694wgcqfpnkqrl-xcode-select.drv'...
building '/nix/store/864jqf16z3nc5y1b7pnbh373mir81ggp-xcrun.drv'...
building '/nix/store/l5fnynjkmzxqy17rzqqdbc8z8x4yhq35-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/174x2873m4aam08w2q69v3dc3n2vacn6-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/174x2873m4aam08w2q69v3dc3n2vacn6-xcodebuild-0.1.2-pre
checking for references to /build/ in /nix/store/174x2873m4aam08w2q69v3dc3n2vacn6-xcodebuild-0.1.2-pre...
```
