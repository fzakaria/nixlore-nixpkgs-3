From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp 2.0.54 -> 2.1.28 (current stable)
Date: Wed, 07 Feb 2018 01:52:33 +0000
Message-ID: <34680.c363629046@nixpkgs.nixlore.dev>
In-Reply-To: <34680@nixpkgs.nixlore.dev>
References: <34680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34680#issuecomment-363629046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34680&attempt_id=f49aa2cb-4aa4-4046-942a-9d5a142f878e)

Partial log (click to expand)
```
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/bin  /nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/sbin
patching script interpreter paths in /nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
moving /nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/sbin/* to /nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28/bin
/nix/store/lmaydjhgb1kyvbnb1k8lcjb3k5swpaqb-burp-2.1.28
```
