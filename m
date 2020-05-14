From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/podman: libpod.conf -> containers.conf
Date: Thu, 14 May 2020 06:45:30 +0000
Message-ID: <87792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87792
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/containers/libpod/releases/tag/v1.9.0
> Initial support for the new `containers.conf` configuration file has been added. `containers.conf` allows for much more detailed configuration of some Podman functionality

> https://github.com/containers/libpod/releases/tag/v1.9.2
> Packages managed by the core Podman team will no longer include a default `libpod.conf`, instead defaulting to `containers.conf`. The default libpod.conf will remain available in the Github repository until the release of Podman 2.0

https://github.com/containers/common/blob/master/docs/containers.conf.5.md

https://github.com/containers/common/blob/master/pkg/config/containers.conf

This file is also used by `buildah` so we might want to move it out of `virtualisation.podman`?

cc @NixOS/podman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87792
base-commit: 740f4ba1adb7558e25353bac9356e0840934bbe5
