From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-node-exporter: work around prometheus/node_exporter#870
Date: Thu, 09 Aug 2018 22:06:31 +0000
Message-ID: <44824.c411913317@nixpkgs.nixlore.dev>
In-Reply-To: <44824@nixpkgs.nixlore.dev>
References: <44824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44824#issuecomment-411913317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44824&attempt_id=db729d9e-13b8-4707-a284-c904c595122c)

Attempted: prometheus-node-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin
shrinking /nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin/bin/node_exporter
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin/bin
patching script interpreter paths in /nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin
checking for references to /build in /nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin...
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
/nix/store/i40fvv7nam4dszrixvdyjg3pvsf1q6xb-node_exporter-0.16.0-bin
```
