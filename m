From: "fragamus" <fragamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bliss package
Date: Tue, 03 Jul 2018 00:56:00 +0000
Message-ID: <42897.rc199658755@nixpkgs.nixlore.dev>
In-Reply-To: <42897.rc199645679@nixpkgs.nixlore.dev>
References: <42897@nixpkgs.nixlore.dev> <42897.rc199645679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42897#discussion_r199658755
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +                unzip "$curSrc"
> +                ;;
> +            *)
> +                ;;
> +        esac
> +  '';
> +
> +  patchPhase = ''

done
