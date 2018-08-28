From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 8.1.0 -> 8.2.1
Date: Tue, 28 Aug 2018 05:02:53 +0000
Message-ID: <45543.c416452133@nixpkgs.nixlore.dev>
In-Reply-To: <45543@nixpkgs.nixlore.dev>
References: <45543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45543#issuecomment-416452133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45543&attempt_id=e93cc1c6-46bc-4e5b-9adc-75821c588184)

Attempted: cups_filters

Partial log (click to expand)
```
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4...
moving /nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/sbin/* to /nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4/bin
/nix/store/d3v8zriyc5nwim85h4nlmwdh43ab0q00-cups-filters-1.20.4
```
