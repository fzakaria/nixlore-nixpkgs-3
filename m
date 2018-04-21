From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jumanpp: init at 1.02
Date: Sat, 21 Apr 2018 09:08:20 +0000
Message-ID: <39056.c383279812@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056#issuecomment-383279812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39056&attempt_id=d7fd7542-5652-4d77-a9f2-bb7512aebdc6)

Attempted: jumanpp

Partial log (click to expand)
```
-- Installing: /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp/libexec/jumanpp/jumandic.jppmdl
-- Installing: /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp/libexec/jumanpp/jumandic.config
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp
shrinking /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp/bin/jumanpp
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp/libexec  /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp/bin
patching script interpreter paths in /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp
checking for references to /build in /nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp...
/nix/store/p4fvv2hkpk69k428cf199q30sy0p4wbk-jumanpp
```
