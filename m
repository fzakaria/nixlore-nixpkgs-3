From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeradius: 3.0.16 -> 3.0.17
Date: Fri, 20 Apr 2018 14:47:39 +0000
Message-ID: <39249.c383120299@nixpkgs.nixlore.dev>
In-Reply-To: <39249@nixpkgs.nixlore.dev>
References: <39249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39249#issuecomment-383120299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39249&attempt_id=7e759bff-48f5-409c-b03a-8c00565f1ead)

Attempted: freeradius

Partial log (click to expand)
```
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/etc/raddb/certs/bootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/sbin/raddebug: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/sbin/rc.radiusd: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/bin/radsqlrelay: interpreter directive changed from "/usr/bin/perl" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/bin/radzap: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/bin/radtest: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/bin/radlast: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17...
moving /nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/sbin/* to /nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17/bin
/nix/store/rsad02fj6fcy0ylzd7f160gbqaj74cm9-freeradius-3.0.17
```
