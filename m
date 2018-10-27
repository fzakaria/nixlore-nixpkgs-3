From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: 0.5.0 -> 0.7.2
Date: Sat, 27 Oct 2018 00:16:48 +0000
Message-ID: <49201.c433574498@nixpkgs.nixlore.dev>
In-Reply-To: <49201@nixpkgs.nixlore.dev>
References: <49201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49201#issuecomment-433574498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49201&attempt_id=03d950f1-bb31-470d-9b61-7a6e1362923b)

Attempted: snapper

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/lib  /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/bin  /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/sbin
patching script interpreter paths in /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2
/nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/lib/pam_snapper/pam_snapper_userdel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/lib/pam_snapper/pam_snapper_useradd.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/lib/pam_snapper/pam_snapper_pamconfig.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/lib/pam_snapper/pam_snapper_homeconvert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2...
moving /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/sbin/* to /nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2/bin
/nix/store/y5vdd91212h86hgrl6kqiac5g47bhgs0-snapper-0.7.2
```
