From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 14.29.26 -> 14.29.28
Date: Sat, 10 Nov 2018 00:32:41 +0000
Message-ID: <50092.c437537346@nixpkgs.nixlore.dev>
In-Reply-To: <50092@nixpkgs.nixlore.dev>
References: <50092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50092#issuecomment-437537346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50092&attempt_id=d67a79cc-80c7-4dd8-8d9e-6edda9b036e3)

Attempted: jmol

Partial log (click to expand)
```
  inflating: /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/share/jsmol/testjsv_predict.htm
  inflating: /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/share/jsmol/testsave.htm
  inflating: /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/share/jsmol/validation.htm
  inflating: /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/share/jsmol/vibrate.htm
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/bin
patching script interpreter paths in /nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28
/nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/bin/jmol: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/am0lc78vmv4wcw63n0ypsz20q7sj4aqh-jmol-14.29.28/share/jmol/jmol.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
```
