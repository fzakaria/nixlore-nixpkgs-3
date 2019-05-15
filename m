From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 20:27:22 +0000
Message-ID: <60423.rc284436547@nixpkgs.nixlore.dev>
In-Reply-To: <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.patch.c549f3c89d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284436547
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -0,0 +1,55 @@
> [...]
> +      '';
> +      homepage = https://code.visualstudio.com/;
> +      downloadPage = https://code.visualstudio.com/Updates;
> +      license = licenses.unfree;
> +      maintainers = with maintainers; [ eadwu synthetica ];
> +      platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    };
> +  })

```suggestion
  }
```
