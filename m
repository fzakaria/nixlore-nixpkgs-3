From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] os-prober: add test and update
Date: Sun, 09 Jun 2019 18:58:40 +0000
Message-ID: <62904.rc291846384@nixpkgs.nixlore.dev>
In-Reply-To: <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
References: <62904@nixpkgs.nixlore.dev> <62904.patch.4cab05598c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62904#discussion_r291846384
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
> @@ -0,0 +1,125 @@
> [...]
> +      PATH=/usr/bin:/bin:/usr/sbin:/sbin $chroot /mnt \
> +        grub-install /dev/vda --force
> +      PATH=/usr/bin:/bin:/usr/sbin:/sbin $chroot /mnt \
> +        update-grub
> +    '';
> +  };
> +
> +  # options to add the disk to the test vim

```suggestion
  # options to add the disk to the test vm
```
