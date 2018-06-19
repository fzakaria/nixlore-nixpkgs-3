From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.7 -> 0.1.8
Date: Tue, 19 Jun 2018 09:34:26 +0000
Message-ID: <42215.c398337588@nixpkgs.nixlore.dev>
In-Reply-To: <42215@nixpkgs.nixlore.dev>
References: <42215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42215#issuecomment-398337588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42215&attempt_id=4c69eb72-bb3d-4815-aa64-85193b021669)

Attempted: tectonic

Partial log (click to expand)
```
warning: tectonic/XeTeXFontMgr_Mac.mm:164:26: warning: comparison of integers of different signs: 'int' and 'unsigned long' [-Wsign-compare]
warning:     if (hyph > 0 && hyph < name.length() - 1) {
warning:                     ~~~~ ^ ~~~~~~~~~~~~~~~~~
warning: 72 warnings generated.
    Finished release [optimized] target(s) in 158.89 secs
installing
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w51x5ryisd0584hka578nkvlpv8zf214-tectonic-0.1.8/bin
patching script interpreter paths in /nix/store/w51x5ryisd0584hka578nkvlpv8zf214-tectonic-0.1.8
```
