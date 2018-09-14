From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snmp-exporter: 0.11.0 -> 0.13.0
Date: Fri, 14 Sep 2018 22:58:35 +0000
Message-ID: <46677.c421505285@nixpkgs.nixlore.dev>
In-Reply-To: <46677@nixpkgs.nixlore.dev>
References: <46677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46677#issuecomment-421505285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46677&attempt_id=3c152d13-2210-42ea-93ae-4183a5ebb34e)

Attempted: prometheus-snmp-exporter

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin
shrinking /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin/bin/snmp_exporter
shrinking /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin/bin/generator
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin/bin
patching script interpreter paths in /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin
checking for references to /build in /nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/y0vk6xp9qans5limzsblaqp4m3n2rwb2-snmp_exporter-0.13.0-bin
```
