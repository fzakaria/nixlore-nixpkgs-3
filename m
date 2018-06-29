From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler_utils: 0.65.0 -> 0.66.0
Date: Fri, 29 Jun 2018 21:44:41 +0000
Message-ID: <42460.c401481824@nixpkgs.nixlore.dev>
In-Reply-To: <42460@nixpkgs.nixlore.dev>
References: <42460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42460#issuecomment-401481824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42460&attempt_id=b1b1d3fd-5d7f-4800-a0fb-ea307a531b0d)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/lib/cups/filter/.imageubrltoindexv4-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3...
moving /nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/sbin/* to /nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3/bin
/nix/store/jl4kqvbcap26m10yamc9x5igvd81nnfw-cups-filters-1.20.3
```
