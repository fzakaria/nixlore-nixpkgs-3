From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.6.1 -> 0.6.2
Date: Sat, 15 Sep 2018 11:18:36 +0000
Message-ID: <46692.c421553782@nixpkgs.nixlore.dev>
In-Reply-To: <46692@nixpkgs.nixlore.dev>
References: <46692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46692#issuecomment-421553782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46692&attempt_id=5ce3db4e-234d-4e70-b5d3-bf3ede58b500)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2
shrinking /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2/bin
patching script interpreter paths in /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2
checking for references to /build in /nix/store/4q2rasvyd1p76pdgfr8cd8dhgjkazqf4-sequeler-0.6.2...
```
