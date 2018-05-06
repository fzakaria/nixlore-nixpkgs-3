From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-dnsmasq-exporter: init at 2018-05-05, add module
Date: Sun, 06 May 2018 12:02:52 +0000
Message-ID: <40028.c386874393@nixpkgs.nixlore.dev>
In-Reply-To: <40028@nixpkgs.nixlore.dev>
References: <40028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40028#issuecomment-386874393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40028&attempt_id=e653d557-b0c1-44c2-99f8-8ef76cb0a808)

Attempted: prometheus-dnsmasq-exporter

Partial log (click to expand)
```
shrinking /nix/store/awdg2kiy42lcd87349xg9213rhqv121y-dnsmasq_exporter-unstable-2018-05-05-bin/bin/dnsmasq_exporter
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awdg2kiy42lcd87349xg9213rhqv121y-dnsmasq_exporter-unstable-2018-05-05-bin/bin
patching script interpreter paths in /nix/store/awdg2kiy42lcd87349xg9213rhqv121y-dnsmasq_exporter-unstable-2018-05-05-bin
checking for references to /build in /nix/store/awdg2kiy42lcd87349xg9213rhqv121y-dnsmasq_exporter-unstable-2018-05-05-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/4fdacyi4ciyc0qgh8aqws5azz5kx75sc-dnsmasq_exporter-unstable-2018-05-05
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4fdacyi4ciyc0qgh8aqws5azz5kx75sc-dnsmasq_exporter-unstable-2018-05-05
checking for references to /build in /nix/store/4fdacyi4ciyc0qgh8aqws5azz5kx75sc-dnsmasq_exporter-unstable-2018-05-05...
/nix/store/awdg2kiy42lcd87349xg9213rhqv121y-dnsmasq_exporter-unstable-2018-05-05-bin
```
