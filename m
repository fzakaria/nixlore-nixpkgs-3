From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: init at 2.10.1
Date: Fri, 10 Aug 2018 07:46:30 +0000
Message-ID: <44859.c412004144@nixpkgs.nixlore.dev>
In-Reply-To: <44859@nixpkgs.nixlore.dev>
References: <44859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44859#issuecomment-412004144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44859&attempt_id=536ff15b-8d4c-4050-9fe8-66e8d730d726)

Attempted: mosml

Partial log (click to expand)
```
shrinking /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/lib/mosml/libmgmp.so
shrinking /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/lib/mosml/libmunix.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/lib  /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/bin 
patching script interpreter paths in /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1
/nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/bin/mosml: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/bin/mosmllex: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1/bin/mosmlc: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-mosml-2.10.1.drv-0 in /nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1...
/nix/store/2y8mpsbmsj4kwvv50qj381rckdrp41p4-mosml-2.10.1
```
