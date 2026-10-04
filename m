From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redshift: drop and rename service to gammastep
Date: Sun, 04 Oct 2026 05:46:52 +0000
Message-ID: <569651.rc4176312051@nixpkgs.nixlore.dev>
In-Reply-To: <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
References: <569651@nixpkgs.nixlore.dev> <569651.patch.9b8d59155ccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569651#discussion_r4176312051
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004054652.9KoWPNalKyeeRcMVALTLQZNE4HNmiWLwmzmC80OnhQw@z>

> diff --git a/pkgs/by-name/ga/gammastep/package.nix b/pkgs/by-name/ga/gammastep/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    '';
> +    license = lib.licenses.gpl3Plus;
> +    homepage = "https://gitlab.com/chinstrap/gammastep";
> +    platforms = lib.platforms.unix;
> +    mainProgram = "gammastep";
> +    maintainers = with lib.maintainers; [ acidbong ];
> +  };
> +}

```suggestion
})
```
