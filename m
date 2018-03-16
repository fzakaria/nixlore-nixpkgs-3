From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.0 -> 1.20.1
Date: Fri, 16 Mar 2018 13:23:18 +0000
Message-ID: <37170.c373711670@nixpkgs.nixlore.dev>
In-Reply-To: <37170@nixpkgs.nixlore.dev>
References: <37170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37170#issuecomment-373711670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37170&attempt_id=4ce03b99-24da-4e95-8dd7-2e8850bfc47c)

Attempted: cups-filters

Partial log (click to expand)
```
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.imageubrltoindexv3-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.imagetops-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.imagetobrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.gstopxl-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.gstopdf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.brftopagedbrf-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/lib/cups/filter/.brftoembosser-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1...
moving /nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/sbin/* to /nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1/bin
/nix/store/bvcxk6v1jxxajwqk3c7zfiph2pkxncw4-cups-filters-1.20.1
```
