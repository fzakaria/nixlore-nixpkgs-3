From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.16.0 -> 1.20.0
Date: Fri, 02 Feb 2018 22:55:43 +0000
Message-ID: <34454.c362732891@nixpkgs.nixlore.dev>
In-Reply-To: <34454@nixpkgs.nixlore.dev>
References: <34454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34454#issuecomment-362732891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34454&attempt_id=none)

Partial log (click to expand)
```
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.texttops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.rastertopclm-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/bash"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0...
moving /nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/sbin/* to /nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0/bin
/nix/store/a3wgxigf7xn6s0v4r2xfdknqa0hnpyk3-cups-filters-1.20.0
```
