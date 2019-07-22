From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lnd: init at 0.7.0-beta
Date: Mon, 22 Jul 2019 13:31:23 +0000
Message-ID: <65263.rc305845747@nixpkgs.nixlore.dev>
In-Reply-To: <65263.patch.594c287e45ce@nixpkgs.nixlore.dev>
References: <65263@nixpkgs.nixlore.dev> <65263.patch.594c287e45ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65263#discussion_r305845747
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1148,6 +1148,19 @@
> [...]
> +        fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB";
> +      }
> +      { longkeyid = "rsa4096/6220AD7846220A52";
> +        fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52";
> +      }
> +    ];
> +  };
>    dalance = {

You should have this with a separate commit (same pr).
