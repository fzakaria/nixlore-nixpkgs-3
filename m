From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.64.0 -> 0.65.0
Date: Sat, 19 May 2018 19:56:56 +0000
Message-ID: <40786.c390428758@nixpkgs.nixlore.dev>
In-Reply-To: <40786@nixpkgs.nixlore.dev>
References: <40786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40786#issuecomment-390428758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40786&attempt_id=159dd53e-81f6-43f8-aa8f-323fc101cbcf)

Attempted: poppler, cups-filters

Partial log (click to expand)
```
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3...
moving /nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/sbin/* to /nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3/bin
/nix/store/bjpg8ni9y5g4kdsn2pfihcg1rdxmyggf-poppler-glib-0.65.0
/nix/store/ff3cwb9q66x9lpyz606cx07bdri813gd-cups-filters-1.20.3
```
