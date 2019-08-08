From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsctl: init at 0.15.4
Date: Thu, 08 Aug 2019 17:17:34 +0000
Message-ID: <63960.rc312150284@nixpkgs.nixlore.dev>
In-Reply-To: <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
References: <63960@nixpkgs.nixlore.dev> <63960.patch.4032ca6bf098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63960#discussion_r312150284
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gsctl/default.nix b/pkgs/applications/misc/gsctl/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0s5bli08wfd9xszx3kc90k51vlgjc00r0qg4mikb6qdc4pxpgsxj";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "The Giant Swarm command line interface";
> +    homepage = https://github.com/giantswarm/gsctl;
> +    license = licenses.asl20;
> +    platforms = platforms.all;

`buildGoPackage` already sets this to the platforms of `go`.
```suggestion
```
