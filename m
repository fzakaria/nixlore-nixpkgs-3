From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: 159 -> 160
Date: Fri, 17 Aug 2018 06:08:04 +0000
Message-ID: <45192.c413767312@nixpkgs.nixlore.dev>
In-Reply-To: <45192@nixpkgs.nixlore.dev>
References: <45192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45192#issuecomment-413767312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45192&attempt_id=023ec448-766b-48d6-a77e-c9bf675d6374)

Attempted: mcelog

Partial log (click to expand)
```
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/unknown-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/iomca-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/bus-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/socket-memory-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/page-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/dimm-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/etc/mcelog/cache-error-trigger: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160...
moving /nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/sbin/* to /nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160/bin
/nix/store/nl4gw075w8r5m13yvqvknmp01v5ghcyg-mcelog-160
```
