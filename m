From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperledger-fabric: init at 1.3.0
Date: Thu, 20 Dec 2018 15:54:52 +0000
Message-ID: <52551.rc243322670@nixpkgs.nixlore.dev>
In-Reply-To: <52551.patch.7af5792076e6@nixpkgs.nixlore.dev>
References: <52551@nixpkgs.nixlore.dev> <52551.patch.7af5792076e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52551#discussion_r243322670
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hyperledger-fabric/default.nix b/pkgs/tools/misc/hyperledger-fabric/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "An implementation of blockchain technology, leveraging familiar and proven technologies";
> +    homepage = https://wiki.hyperledger.org/projects/Fabric;
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.marsam ];
> +    platforms = platforms.all;

```suggestion

```

This is set automatically by `buildGoPackage`
https://github.com/NixOS/nixpkgs/blob/ca0c253a8066d32518e015e1befa27879fffcde0/pkgs/development/go-modules/generic/default.nix#L234
