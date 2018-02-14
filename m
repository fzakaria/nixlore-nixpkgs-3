From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eprover: fix build in non-GCC environments
Date: Wed, 14 Feb 2018 22:58:42 +0000
Message-ID: <34986.c365773363@nixpkgs.nixlore.dev>
In-Reply-To: <34986@nixpkgs.nixlore.dev>
References: <34986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34986#issuecomment-365773363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34986&attempt_id=4c81e2fa-c97b-4e4b-bc38-19143d8dc018)

Partial log (click to expand)
```
shrinking /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/bin/e_deduction_server
shrinking /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/bin/eprover
gzipping man pages under /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/bin 
patching script interpreter paths in /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0
/nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/bin/eproof: interpreter directive changed from "/bin/bash -f" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -f"
/nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0/bin/eproof_ram: interpreter directive changed from "/bin/bash -f" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -f"
checking for references to /tmp/nix-build-eprover-2.0.drv-0 in /nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0...
/nix/store/4grzd7l2a6qxwxzgk84ngdg8p6piqifl-eprover-2.0
```
