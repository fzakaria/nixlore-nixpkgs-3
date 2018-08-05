From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 14:48:45 +0000
Message-ID: <44496.rc207739011@nixpkgs.nixlore.dev>
In-Reply-To: <44496.patch.a08b633fe7b6@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.patch.a08b633fe7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207739011
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hylafaxplus/default.nix b/pkgs/servers/hylafaxplus/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    utillinux  # for `agetty` command
> +    zlib
> +    jbigkit  # optional
> +    lcms2  # optional
> +    openldap  # optional
> +    pam  # optional
> +  ];
> +  postPatch = ''. "${postPatch}"'';

you can assume `postPatch` to to contain spaces, since the nix store does not.
