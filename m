From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sun, 18 Aug 2019 00:03:50 +0000
Message-ID: <63773.rc314963558@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.1515afe8796c@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.1515afe8796c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963558
X-GitHub-Login: worldofpeace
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

I'm not sure if we should imply for success but to just improve it's performance in that environment.

```
Several settings are tweaked to improve Nix and the installers performance under memory-constrained environments.
```
