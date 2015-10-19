From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim plugins handling
Date: Mon, 19 Oct 2015 22:06:59 +0000
Message-ID: <10488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10488
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very new to Nix OS (but experienced in other distros), and now I am trying to install vim plugins using the `environment.systemPackages`. The first one I try is `vim-addon-nix`, but after a `nixos-rebuild switch`, no file is highlighted. I also read https://nixos.org/wiki/Vim_plugins , but I tried many times to put that into `configuration.nix`, and none of them succeeded. Some tell me that there is no field `vim_configurable`, some tell me that I have infinite recursion. When I stopped trying VAM, `addon-nix` either does not work at all, or has missing dependencies. Do vim plugins have dependency handled properly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10488
