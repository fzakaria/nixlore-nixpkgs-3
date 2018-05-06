From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-dnsmasq-exporter: init at 2018-05-05, add module
Date: Sun, 06 May 2018 12:15:27 +0000
Message-ID: <40028.c386875182@nixpkgs.nixlore.dev>
In-Reply-To: <40028@nixpkgs.nixlore.dev>
References: <40028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40028#issuecomment-386875182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40028&attempt_id=999c9c9d-1820-4583-86bd-13b917365439)

Attempted: prometheus-dnsmasq-exporter

Partial log (click to expand)
```
shrinking /nix/store/xayj19sl19ra2j65k6yq9dbm8msh5llr-dnsmasq_exporter-unstable-2018-05-05-bin/bin/dnsmasq_exporter
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xayj19sl19ra2j65k6yq9dbm8msh5llr-dnsmasq_exporter-unstable-2018-05-05-bin/bin
patching script interpreter paths in /nix/store/xayj19sl19ra2j65k6yq9dbm8msh5llr-dnsmasq_exporter-unstable-2018-05-05-bin
checking for references to /build in /nix/store/xayj19sl19ra2j65k6yq9dbm8msh5llr-dnsmasq_exporter-unstable-2018-05-05-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/dx8jx9z0b0hrb7n3i8rznbia42b123h9-dnsmasq_exporter-unstable-2018-05-05
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dx8jx9z0b0hrb7n3i8rznbia42b123h9-dnsmasq_exporter-unstable-2018-05-05
checking for references to /build in /nix/store/dx8jx9z0b0hrb7n3i8rznbia42b123h9-dnsmasq_exporter-unstable-2018-05-05...
/nix/store/xayj19sl19ra2j65k6yq9dbm8msh5llr-dnsmasq_exporter-unstable-2018-05-05-bin
```
