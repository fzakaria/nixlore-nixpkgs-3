From: "jameskoch2" <jameskoch2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mono50 doesn't include msbuild
Date: Tue, 26 Sep 2017 19:27:32 +0000
Message-ID: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817
X-GitHub-Login: jameskoch2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As of mono 5.0 mono's xbuild tool is being [deprecated in favor of the finally-open-sourced msbuild](http://www.mono-project.com/docs/about-mono/releases/5.0.0/#msbuild). Mono now ships with msbuild.

[Current mono nix 5.0 package](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/mono) includes xbuild but msbuild is nowhere to be found in my /nix/store, nor on the PATH.

### Steps to reproduce

(I will improve these)

1. Run `nix-shell -p mono50`
2. `which msbuild`


## Technical details

* System: ProductName: Mac OS X; ProductVersion: 10.12.6; BuildVersion: 16G29
* Nix version: nix-shell (Nix) 1.11.10
* Nixpkgs version: 17.09pre108299.ec9a23332f
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29817
