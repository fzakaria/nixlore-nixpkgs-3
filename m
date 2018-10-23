From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cedille bug fixes
Date: Tue, 23 Oct 2018 15:08:55 +0000
Message-ID: <48812.c432287079@nixpkgs.nixlore.dev>
In-Reply-To: <48812@nixpkgs.nixlore.dev>
References: <48812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48812#issuecomment-432287079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48812&attempt_id=d13eda95-5f3c-4cbf-9aab-12b4c5866060)

Attempted: cedille

Partial log (click to expand)
```
ld: warning: /nix/store/fxnlihrix22xsxqkrq8gd3n9ym625868-libiconv-osx-10.11.6/lib/libiconv.dylib, ignoring unexpected dylib file
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
[250 of 338] Compiling Agda.TypeChecking.SizedTypes ( src/full/Agda/TypeChecking/SizedTypes.hs, dist/build/Agda/TypeChecking/SizedTypes.p_o )
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
ld: warning: /nix/store/fxnlihrix22xsxqkrq8gd3n9ym625868-libiconv-osx-10.11.6/lib/libiconv.dylib, ignoring unexpected dylib file
ld: warning: /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation, ignoring unexpected dylib file
building of '/nix/store/xs5qiiwrzyajhsl7xrpwvdc42a21zr3k-Agda-2.5.4.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/pmh63d2ggh69f6lw314mbfxb9fv4lqzb-cedille-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pmh63d2ggh69f6lw314mbfxb9fv4lqzb-cedille-1.0.0.drv' failed
```
