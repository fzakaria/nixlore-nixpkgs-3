From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Mon, 23 Apr 2018 09:58:09 +0000
Message-ID: <39099.rc183337592@nixpkgs.nixlore.dev>
In-Reply-To: <39099.rc182751523@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.rc182751523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r183337592
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -343,6 +343,15 @@ in
>              (<literal>virtio</literal> or <literal>scsi</literal>).
>            '';
>          };
> +
> +      guestAgent =

Ig uess I'll follow the pattern virtualboxGuest, hypvGuest with qemuGuest (https://nixos.org/nixos/options.html#guest)
