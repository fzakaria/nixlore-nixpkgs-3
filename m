From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd: 2.0.20180222 -> 2.0.20180410
Date: Thu, 12 Apr 2018 12:45:24 +0000
Message-ID: <38843.c380792178@nixpkgs.nixlore.dev>
In-Reply-To: <38843@nixpkgs.nixlore.dev>
References: <38843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38843#issuecomment-380792178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38843&attempt_id=3298c4a5-1483-4b24-aab4-9bfbbb006254)

Attempted: miniupnpd

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/init.d/miniupnpd: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/miniupnpd/miniupnpd_functions.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/miniupnpd/ip6tables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/miniupnpd/ip6tables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/miniupnpd/iptables_removeall.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/etc/miniupnpd/iptables_init.sh: interpreter directive changed from " /bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410...
moving /nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/sbin/* to /nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410/bin
/nix/store/2x9f8mpagddmyjg8nl5s4akr0vqikm6c-miniupnpd-2.0.20180410
```
