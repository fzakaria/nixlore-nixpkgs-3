From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.6.1 -> 0.6.2
Date: Sat, 15 Sep 2018 11:19:26 +0000
Message-ID: <46692.c421553816@nixpkgs.nixlore.dev>
In-Reply-To: <46692@nixpkgs.nixlore.dev>
References: <46692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46692#issuecomment-421553816
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46692&attempt_id=7b15c46a-a012-4b4a-a02c-b1e7d315bbaf)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2
shrinking /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2/bin
patching script interpreter paths in /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2
checking for references to /build in /nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2...
/nix/store/wglakk1s5jr2hs2hpn6f9q6yr7yq7606-sequeler-0.6.2
```
