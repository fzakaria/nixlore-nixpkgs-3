From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Thu, 25 Apr 2019 14:59:04 +0000
Message-ID: <59981.rc278593379@nixpkgs.nixlore.dev>
In-Reply-To: <59981.patch.75fe04ef94fa@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev> <59981.patch.75fe04ef94fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#discussion_r278593379
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/update.nix b/pkgs/servers/web-apps/discourse/update.nix
> @@ -0,0 +1,37 @@
> [...]
> +    gnutar
> +    gzip
> +  ];
> +in writeScript "update-discourse" ''
> +  #!${runtimeShell}
> +  PATH=${binPath}
> +c
> +  touch o

what is this for?
