From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.11.0 -> 0.13.0
Date: Fri, 14 Sep 2018 23:09:32 +0000
Message-ID: <46677.c421506954@nixpkgs.nixlore.dev>
In-Reply-To: <46677@nixpkgs.nixlore.dev>
References: <46677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46677#issuecomment-421506954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46677&attempt_id=90a947cd-7e3a-4f0a-b3dc-34aaf84c6cbf)

Attempted: prometheus-snmp-exporter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin
shrinking /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin/bin/generator
shrinking /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin/bin/snmp_exporter
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin/bin
patching script interpreter paths in /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin
checking for references to /build in /nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/0jkqbvn1a8rskdg2v605qr16w6q80lxp-snmp_exporter-0.13.0-bin
```
