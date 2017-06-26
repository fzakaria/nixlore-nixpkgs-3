From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 26 Jun 2017 21:20:30 +0000
Message-ID: <26492.rc124125190@nixpkgs.nixlore.dev>
In-Reply-To: <26492.patch.7b5d72ce048f@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.patch.7b5d72ce048f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r124125190
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/4.8.nix b/pkgs/applications/virtualization/xen/4.8.nix
> @@ -0,0 +1,218 @@
> [...]
> +        url = https://xenbits.xen.org/git-http/ovmf.git;
> +        rev = "173bf5c847e3ca8b42c11796ce048d8e2e916ff8";
> +        sha256 = "07zmdj90zjrzip74fvd4ss8n8njk6cim85s58mc6snxmqqv7gmcr";
> +      };
> +      meta.description = "Xen's fork of OVMF";
> +    };
> +  } // {
> +    # TODO: patch Xen to make this optional?

If this is important, create an issue for this.
