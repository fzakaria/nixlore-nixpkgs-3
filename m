From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: add all needed execve runtime paths
Date: Mon, 12 Nov 2018 17:24:44 +0000
Message-ID: <50277.c437963268@nixpkgs.nixlore.dev>
In-Reply-To: <50277@nixpkgs.nixlore.dev>
References: <50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50277#issuecomment-437963268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50277&attempt_id=05c51770-01a4-4298-9f6d-e0960eeba812)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv4-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4...
moving /nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/sbin/* to /nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4/bin
/nix/store/mj9swdmxhil6vjp0rf7zs4rr7dq86mkz-cups-filters-1.20.4
```
