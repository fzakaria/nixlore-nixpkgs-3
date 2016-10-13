From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rootfs tarball
Date: Thu, 13 Oct 2016 18:05:35 +0000
Message-ID: <19522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19522
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to build a NixOS `Dockerfile` from scratch.
For this, it is easiest to have a `rootfs.tar.xz`.
Running something like `NIXOS_CONFIG=/home/nequi/dev/DevSetup/docker/configuration.nix nix-build -A config.system.build.tarball --argstr system x86_64-linux` will give me a tarball, which I assume to be the rootfs under a different name.

This tarball does not quite work for me but that is not what this is about.

Is there a place on Hydra that keeps the tarballs used to create the ISOs for official releases?
I tried looking through some evaluations but could not find anything.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19522
