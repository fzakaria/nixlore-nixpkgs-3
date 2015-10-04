From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install unstable 16.03pre69762 fails
Date: Sun, 04 Oct 2015 20:56:44 +0000
Message-ID: <10230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

installing from unstable nixos machine to /mnt; nixos-install fails: 

 /nix/store/ycl4b69q5k43z0cnyyl8dw4w52jid3na-stage-1-init.sh.drv
  /nix/store/rhga7k8yismf8fr4acp8cra5zmgfvc4x-initrd.drv
  /nix/store/ylz62ka1qap5jnvf58f4i5ynq7hbcd6g-users-groups.json.drv
  /nix/store/rrg5li911g26s76k3rkcksxzypxh93k6-nixos-system-nixos-16.03pre69762.e916273.drv
these paths will be fetched (0.00 MiB download, 8.32 MiB unpacked):
  /nix/store/8ignm13qyb4npb00y01yj6szj9zhhj62-libXt-1.1.5
  /nix/store/azadkmfzykwb8h1y007831zwd8vbz2li-libXmu-1.1.2
  /nix/store/gsc42mc0vqfpl8d078zm07jy5xva7r4w-libX11-1.6.3
  /nix/store/r3xv21sfbky2pi0x8gypidal63m057f7-libxcb-1.11.1
  /nix/store/r457i29jhs433sgj7dnv02a2jrf2j0qz-dbus-tools-1.8.20
  /nix/store/w7rkbg3vsvbpcw6zfy5dahlrf41wp3js-xauth-1.0.9
  /nix/store/wncmry3c49vgkg7y4c72s1khwzkzhggq-libXext-1.3.3
building path(s) ‘/nix/store/0r3h90h24qdb7jaqyyxd63k5fh3d1clk-users-groups.json’
while setting up the build environment: executing ‘/nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash’: Permission denied
builder for ‘/nix/store/ylz62ka1qap5jnvf58f4i5ynq7hbcd6g-users-groups.json.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/rrg5li911g26s76k3rkcksxzypxh93k6-nixos-system-nixos-16.03pre69762.e916273.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rrg5li911g26s76k3rkcksxzypxh93k6-nixos-system-nixos-16.03pre69762.e916273.drv’ failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10230
