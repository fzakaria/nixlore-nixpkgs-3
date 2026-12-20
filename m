From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.corefreq: install module through modules_install
Date: Sun, 20 Dec 2026 01:54:08 +0000
Message-ID: <604737.c7878582418@nixpkgs.nixlore.dev>
In-Reply-To: <604737@nixpkgs.nixlore.dev>
References: <604737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604737#issuecomment-7878582418
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220015408.DAhbuzLFtOyNnAdAkaPxiM6qwTv6upJn9NtCWE3SCBE@z>

@mrene should `linuxKernel.packages.linux_6_6.corefreq` be marked as broken? 7.3 only matters if it becomes LTS.

- https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.linuxKernel.packages.linux_6_6.corefreq.x86_64-linux - broken since 2026-10-28
- https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.linuxKernel.packages.linux_6_6.corefreq.aarch64-linux - broken since 2026-10-28
