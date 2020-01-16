From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Thu, 16 Jan 2020 13:49:29 +0000
Message-ID: <77826.rc367426090@nixpkgs.nixlore.dev>
In-Reply-To: <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev> <77826.patch.b02d4793234b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#discussion_r367426090
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/luks-file-systems.xml b/nixos/doc/manual/configuration/luks-file-systems.xml
> @@ -37,4 +37,37 @@ Enter passphrase for /dev/disk/by-uuid/3f6b0024-3a44-4fde-a43a-767b872abe5d: ***
> [...]
> +Password:
> +Password (again):
> +Old password:
> +Old password (again):
> +Added to key to device /dev/sda2, slot: 2
> +</screen>
> +
> +  To ensure that this file system is automatically decrypted using the FIDO2 compatible key, add the following to <filename>configuration.nix</filename>:

This is a great PR, thank you!  Question -- does this require tapping the physical token?
