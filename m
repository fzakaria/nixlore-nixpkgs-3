From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Tue, 28 Aug 2018 04:56:42 +0000
Message-ID: <45543.c416451288@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-416451288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=6df9b465-5ff9-4eeb-91c7-51cdbb616c7b)

Attempted: cups_filters

Partial log (click to expand)
```
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.vectortobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.vectortopdf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.musicxmltobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv4-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4...
moving /nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/sbin/* to /nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4/bin
/nix/store/fwdc5aksdmckfqm3pyi127bzdbqndgxx-cups-filters-1.20.4
```
