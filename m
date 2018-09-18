From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-json-exporter: 2016-09-13 -> 2017-10-06, add bool support
Date: Tue, 18 Sep 2018 14:32:54 +0000
Message-ID: <46835.c422417716@nixpkgs.nixlore.dev>
In-Reply-To: <46835@nixpkgs.nixlore.dev>
References: <46835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46835#issuecomment-422417716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46835&attempt_id=edd62988-ed72-4bb0-a0a5-45b0a0c61f8a)

Attempted: prometheus-json-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin
shrinking /nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin/bin/prometheus-json-exporter
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin/bin
patching script interpreter paths in /nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin
checking for references to /build in /nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/7qm01k6q2y0jsniz0nv9dzi5kjf9syhp-prometheus-json-exporter-unstable-2017-10-06-bin
```
