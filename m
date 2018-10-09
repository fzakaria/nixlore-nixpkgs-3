From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:46:27 +0000
Message-ID: <48124.c428364229@nixpkgs.nixlore.dev>
In-Reply-To: <48124@nixpkgs.nixlore.dev>
References: <48124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48124#issuecomment-428364229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48124&attempt_id=67bfc2bb-8ac0-4845-99fc-c30cfc9eac24)

Attempted: net_snmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/lib  /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/bin  /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/sbin
patching script interpreter paths in /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3
/nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/bin/net-snmp-create-v3-user: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/bin/net-snmp-config: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/bin/mib2c-update: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3...
moving /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/sbin/* to /nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3/bin
/nix/store/ms0vpjaqgl96i18194fdywvl798fa30q-net-snmp-5.7.3
```
