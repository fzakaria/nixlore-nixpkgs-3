From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.1 -> 1.20.2
Date: Sun, 01 Apr 2018 10:56:28 +0000
Message-ID: <38294.c377778795@nixpkgs.nixlore.dev>
In-Reply-To: <38294@nixpkgs.nixlore.dev>
References: <38294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38294#issuecomment-377778795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38294&attempt_id=c3dc978c-e9ce-41bc-97a3-cbfe06c65aa7)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2...
moving /nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/sbin/* to /nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2/bin
/nix/store/dhy8g2r989l760mhcyacmlq002vlq205-cups-filters-1.20.2
```
