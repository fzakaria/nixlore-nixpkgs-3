From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.2 -> 1.20.3
Date: Fri, 20 Apr 2018 14:27:57 +0000
Message-ID: <39252.c383113923@nixpkgs.nixlore.dev>
In-Reply-To: <39252@nixpkgs.nixlore.dev>
References: <39252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39252#issuecomment-383113923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39252&attempt_id=77604ca5-ab94-4955-9ba8-73bff06e51de)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3...
moving /nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/sbin/* to /nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3/bin
/nix/store/k5yr73gvwd2p8wspbdnjzpv4jkk1ajfi-cups-filters-1.20.3
```
