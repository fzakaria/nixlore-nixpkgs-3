From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.19 -> 14.29.22
Date: Thu, 20 Sep 2018 19:43:47 +0000
Message-ID: <47043.c423308684@nixpkgs.nixlore.dev>
In-Reply-To: <47043@nixpkgs.nixlore.dev>
References: <47043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47043#issuecomment-423308684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47043&attempt_id=eaeae2ac-51aa-4be7-8fca-59ecfa78fb5d)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/share/jsmol/testjsv_predict.htm
  inflating: /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/share/jsmol/testsave.htm
  inflating: /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/share/jsmol/validation.htm
  inflating: /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/share/jsmol/vibrate.htm
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/bin
patching script interpreter paths in /nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22
/nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/f2r2zbsv5jais8jjamcyj1cbv4s29ya1-jmol-14.29.22/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
```
