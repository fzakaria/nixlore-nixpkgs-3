From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symmetrica: Add darwin support
Date: Tue, 14 Aug 2018 18:42:49 +0000
Message-ID: <45011.c412975209@nixpkgs.nixlore.dev>
In-Reply-To: <45011@nixpkgs.nixlore.dev>
References: <45011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45011#issuecomment-412975209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45011&attempt_id=9d8f20c9-5b5b-4a25-9ed1-8aab0680179d)

Attempted: symmetrica

Partial log (click to expand)
```
cc -c -O2 -DFAST -DALLTRUE zyk.c
cc -DALLTRUE -DFAST test.c bar.o bi.o boe.o bruch.o classical.o de.o di.o ff.o galois.o ga.o gra.o hash.o hiccup.o io.o ko.o list.o lo.o ma.o mee.o mem.o mes.o mhe.o mhh.o mhm.o mhp.o mhs.o mmm.o mms.o mod_dg_sbd.o mo.o mpp.o mps.o mse.o msh.o msm.o mss.o muir.o na.o nb.o nc.o nu.o part.o pee.o peh.o pem.o perm.o pes.o phe.o phh.o phm.o phs.o plet.o pme.o pmh.o poly.o ppe.o pph.o ppm.o ppp.o pps.o pr.o pse.o psh.o psm.o pss.o rest.o rh.o sab.o sb.o sc.o sr.o ta.o teh.o tem.o tep.o tes.o the.o thm.o thp.o ths.o tme.o tmh.o tmp.o tms.o tpe.o tph.o tpm.o tps.o tse.o tsh.o tsm.o tsp.o vc.o zo.o zykelind.o zyk.o -o test -lm
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rldy661g5nvbhipr43676p14c8969xar-symmetrica-2.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rldy661g5nvbhipr43676p14c8969xar-symmetrica-2.0/lib
patching script interpreter paths in /nix/store/rldy661g5nvbhipr43676p14c8969xar-symmetrica-2.0
checking for references to /build in /nix/store/rldy661g5nvbhipr43676p14c8969xar-symmetrica-2.0...
/nix/store/rldy661g5nvbhipr43676p14c8969xar-symmetrica-2.0
```
