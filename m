From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.0 -> 1.20.1
Date: Fri, 16 Mar 2018 13:21:54 +0000
Message-ID: <37170.c373711323@nixpkgs.nixlore.dev>
In-Reply-To: <37170@nixpkgs.nixlore.dev>
References: <37170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37170#issuecomment-373711323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37170&attempt_id=90a47731-b9de-4e3b-8ab8-5483446b7b02)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/lib/cups/filter/.imageubrltoindexv4-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-cups-filters-1.20.1.drv-0 in /nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1...
moving /nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/sbin/* to /nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1/bin
/nix/store/233chsllrfymrvizn74nf8sav0r0llrb-cups-filters-1.20.1
```
