From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-node-exporter: work around prometheus/node_exporter#870
Date: Thu, 09 Aug 2018 17:10:11 +0000
Message-ID: <44824.c411830162@nixpkgs.nixlore.dev>
In-Reply-To: <44824@nixpkgs.nixlore.dev>
References: <44824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44824#issuecomment-411830162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44824&attempt_id=5ac624e2-bad7-4b3f-8908-28ef53c1a7b8)

Attempted: prometheus-node-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin
shrinking /nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin/bin/node_exporter
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin/bin
patching script interpreter paths in /nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin
checking for references to /build in /nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin...
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
/nix/store/v0j3pn7gjrbficw1lmf3x7x8g35n6lvb-node_exporter-0.16.0-bin
```
