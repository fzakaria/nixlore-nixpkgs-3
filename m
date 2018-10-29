From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: why i need cplex when install haskell.packages.ghc844?
Date: Mon, 29 Oct 2018 12:19:38 +0000
Message-ID: <49388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49388
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't want to install the cplex in my machine. 
but when i install ghc844, it report cplex error!
```bash
[larluo@nixos-larluo:~]$ proxychains4 nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -iA haskell.packages.ghc844
......
......
installing 'zxcvbn-c-1.0.1'
error: This nix expression requires that the cplex installer is already
downloaded to your machine. Get it from IBM: 
https://developer.ibm.com/docloud/blog/2017/12/20/cplex-optimization-studio-12-8-now-available/ 

Set `cplex.releasePath = /path/to/download;` in your
~/.config/nixpkgs/config.nix for `nix-*` commands, or
`config.cplex.releasePath = /path/to/download;` in your
`configuration.nix` for NixOS.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49388
