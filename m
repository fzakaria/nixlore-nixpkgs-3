From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/qemu: tell qemu where to find smbd
Date: Sun, 10 Jun 2018 21:34:13 +0000
Message-ID: <41615.c396083769@nixpkgs.nixlore.dev>
In-Reply-To: <41615@nixpkgs.nixlore.dev>
References: <41615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41615#issuecomment-396083769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41615&attempt_id=97d0cf25-d31e-4d24-a2f2-9cae5774d302)

Attempted: qemu_kvm

Partial log (click to expand)
```
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
find: '/nix/store/ijrlrd8jrls2a8s0dikwvs1yqkb900r6-qemu-host-cpu-only-2.12.0-ga': No such file or directory
/nix/store/gywyj53ikrdmqim1xjn9aasy8sir9hsy-qemu-host-cpu-only-2.12.0
```
