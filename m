From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Thu, 29 Nov 2018 04:55:28 +0000
Message-ID: <48091.rc237352936@nixpkgs.nixlore.dev>
In-Reply-To: <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r237352936
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    [ stdenv.cc.libc ];
> +
> +  meta = {
> +    description = "Helix Command-Line Client (p4)";
> +    homepage = https://www.perforce.com;
> +    license = stdenv.lib.licenses.unfreeRedistributable;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = [ stdenv.lib.maintainers.nathyong ];

```suggestion
    maintainers = [ maintainers.nathyong ];
```
