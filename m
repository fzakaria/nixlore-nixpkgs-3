From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: Do not allow missing kernel modules in initrd
Date: Wed, 13 Jan 2021 07:57:34 +0000
Message-ID: <78430.c759274393@nixpkgs.nixlore.dev>
In-Reply-To: <78430@nixpkgs.nixlore.dev>
References: <78430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78430#issuecomment-759274393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit also broke our [aarch64 ISO build](https://hydra.nixos.org/build/134992689) and thus is blocking `nixos-unstable` channel.
> modprobe: FATAL: Module vmw_balloon not found in directory /nix/store/jz2zc29g4lw24jhcb452ph2ji4jp70mj-linux-5.4.88-modules/lib/modules/5.4.88
