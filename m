From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.8 -> 0.1.9
Date: Sat, 15 Sep 2018 20:59:10 +0000
Message-ID: <46714.c421633696@nixpkgs.nixlore.dev>
In-Reply-To: <46714@nixpkgs.nixlore.dev>
References: <46714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46714#issuecomment-421633696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46714&attempt_id=102c699f-d112-485d-bac7-5fe3b82bd6af)

Attempted: tectonic

Partial log (click to expand)
```
warning:     if (hyph > 0 && hyph < name.length() - 1) {
warning:                     ~~~~ ^ ~~~~~~~~~~~~~~~~~
warning: 72 warnings generated.
    Finished release [optimized] target(s) in 5m 34.04s
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ia7zm5lcxmbzafayfv93likbqvwcc8gl-tectonic-0.1.9/bin
patching script interpreter paths in /nix/store/ia7zm5lcxmbzafayfv93likbqvwcc8gl-tectonic-0.1.9
/nix/store/ia7zm5lcxmbzafayfv93likbqvwcc8gl-tectonic-0.1.9
```
