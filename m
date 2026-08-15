From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zingo-pc: init at 3.1.1-210
Date: Sat, 15 Aug 2026 16:42:17 +0000
Message-ID: <541239.rc3789787147@nixpkgs.nixlore.dev>
In-Reply-To: <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.patch.74112d48789a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r3789787147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815164217.H_l5W4WfDUholDZ6zODcT3EVtnFrhYjFqpPk_xPnJn0@z>

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +        "zcash"
> +        "wallet"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Shielded Zcash light-client wallet.";

```suggestion
    description = "Shielded Zcash light-client wallet";
```
