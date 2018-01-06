From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: Separate profiles
Date: Sat, 06 Jan 2018 13:14:32 +0000
Message-ID: <32776.rc160025550@nixpkgs.nixlore.dev>
In-Reply-To: <32776.rc157381411@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev> <32776.rc157381411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776#discussion_r160025550
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/grow-partition.nix b/nixos/modules/virtualisation/grow-partition.nix
> @@ -1,6 +1,4 @@
> -# This module automatically grows the root partition on virtual machines.
> -# This allows an instance to be created with a bigger root filesystem
> -# than provided by the machine image.
> +# This profile is deprecated, use boot.growPartition directly.

Good idea. Addressed in #33521
