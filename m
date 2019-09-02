From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Mon, 02 Sep 2019 01:59:53 +0000
Message-ID: <67232.rc319788304@nixpkgs.nixlore.dev>
In-Reply-To: <67232.patch.db9b5f552522@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.patch.db9b5f552522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r319788304
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -0,0 +1,52 @@
> [...]
> +  containerName = "container";
> +  containerRoot = "/var/lib/machines/${containerName}";
> +
> +in {
> +  name = "systemd-machinectl";
> +
> +  machine = { lib, ... }: {
> +    # use networkd to optain systemd network setup

```suggestion
    # use networkd to obtain systemd network setup
```
