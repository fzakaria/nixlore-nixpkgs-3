From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sun, 18 Aug 2019 00:11:02 +0000
Message-ID: <63773.rc314963839@nixpkgs.nixlore.dev>
In-Reply-To: <63773.rc314963558@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.rc314963558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/profiles/installation-device.xml b/nixos/doc/manual/configuration/profiles/installation-device.xml
> @@ -6,33 +6,31 @@
> [...]
>   </para>
> 
>   <para>
> -  Finally, vim is installed, root is set to not have a password, the kernel is
> -  made more silent for remote public IP installs, and several settings are
> -  tweaked so that the installer has a better chance of succeeding under
> -  low-memory environments.
> +  Several settings are tweaked so that the installer has a better chance of

This could be misinterpreted at "making it faster", but it seems more to be a "getting it to work at all".
