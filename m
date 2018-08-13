From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.0.5-1 -> 1.0.6-1
Date: Mon, 13 Aug 2018 12:12:28 +0000
Message-ID: <44950.c412497458@nixpkgs.nixlore.dev>
In-Reply-To: <44950@nixpkgs.nixlore.dev>
References: <44950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44950#issuecomment-412497458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44950&attempt_id=b4278f21-6f0e-4969-b500-c9549d6a54cf)

Attempted: protonmail-bridge

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1
shrinking /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1/lib/Desktop-Bridge
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1/lib  /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1/bin
patching script interpreter paths in /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1
/nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1/lib/Desktop-Bridge.sh: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1...
/nix/store/f9nmq2xcv35rg0ngpq5h67fv4lnxqdi5-protonmail-bridge-1.0.6-1
```
