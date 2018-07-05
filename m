From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Asterisk xmpp support
Date: Thu, 05 Jul 2018 01:14:52 +0000
Message-ID: <43060.c402579951@nixpkgs.nixlore.dev>
In-Reply-To: <43060@nixpkgs.nixlore.dev>
References: <43060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43060#issuecomment-402579951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43060&attempt_id=55380705-28d0-4b42-99e4-31b16c240ab7)

Attempted: asterisk, iksemel

Partial log (click to expand)
```
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/var/lib/asterisk/scripts/ast_coredumper: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/var/lib/asterisk/scripts/ast_loggrabber: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/sbin/safe_asterisk: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/sbin/autosupport: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/sbin/astgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/sbin/astversion: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0...
moving /nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/sbin/* to /nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0/bin
/nix/store/izwhlg7a52mkl0v9525vllphr960krn9-asterisk-15.3.0
/nix/store/jgwx8g4slv9j8z329z2w8sp0shajw4mz-iksemel-1.4.2
```
