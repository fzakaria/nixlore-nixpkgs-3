From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.opus: init at 0.8
Date: Fri, 23 Feb 2018 23:53:49 +0000
Message-ID: <35428.c368173006@nixpkgs.nixlore.dev>
In-Reply-To: <35428@nixpkgs.nixlore.dev>
References: <35428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35428#issuecomment-368173006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35428&attempt_id=9d8b7ebe-2cdd-4037-bc11-24e3bd1610bf)

Partial log (click to expand)
```
mkdir -p /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8/lib/deadbeef
cp opus.so /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8/lib/deadbeef
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8
shrinking /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8/lib/deadbeef/opus.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8/lib 
patching script interpreter paths in /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8
checking for references to /tmp/nix-build-deadbeef-opus-plugin-0.8.drv-0 in /nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8...
/nix/store/cspqkbawnfdp2h99bknj2v8vjx7pcnf1-deadbeef-opus-plugin-0.8
```
