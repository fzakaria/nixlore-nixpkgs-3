From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 20:30:22 +0000
Message-ID: <60423.rc284437595@nixpkgs.nixlore.dev>
In-Reply-To: <60423.patch.407988726501@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.patch.407988726501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284437595
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -0,0 +1,54 @@
> [...]
> +      '';
> +      homepage = https://github.com/VSCodium/vscodium;
> +      downloadPage = https://github.com/VSCodium/vscodium/releases;
> +      license = licenses.mit;
> +      maintainers = with maintainers; [];
> +      platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    };
> +  })

```suggestion
  }
```
