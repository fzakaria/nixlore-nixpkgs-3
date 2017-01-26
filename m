From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:33:58 +0000
Message-ID: <16654.rc97976298@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.e92b8402b05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97976298
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/default.nix b/nixos/modules/security/permissions-wrappers/default.nix
> @@ -0,0 +1,198 @@
> [...]
> +          }
> +        ];
> +      description = ''
> +        This option sets capabilities on a wrapper program that
> +        propagates those capabilities down to the wrapped, real
> +        program.
> +
> +        The `program` attribute is the name of the program to be

the docs we have to use `<literal></literal>`, backticks won't work (I've failed this way too often)
