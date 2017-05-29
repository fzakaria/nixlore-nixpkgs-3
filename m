From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Mon, 29 May 2017 19:19:15 +0000
Message-ID: <26214.rc118977920@nixpkgs.nixlore.dev>
In-Reply-To: <26214.patch.c93d68b6ed77@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev> <26214.patch.c93d68b6ed77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#discussion_r118977920
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
> @@ -191,56 +191,6 @@ in
>      };
>    };
>  
> -  # TODO: remove this
> -  systemd.services.fetch-ssh-keys =
> -    { description = "Fetch host keys and authorized_keys for root user";

How does this works now?
