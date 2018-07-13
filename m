From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 18:18:51 +0000
Message-ID: <43470.rc202433983@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202433983
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -5,7 +5,7 @@
>  # This directory menaces with spikes of Nix code. It is terrifying.
>  #
>  # If this is your first time here, you should probably install the dwarf-fortress-full package,
> -# for instance with `environment.systempackages = [ pkgs.dwarf-fortress.dwarf-fortress-full ];`.
> +# for instance with `environment.systemPackages = [ pkgs.dwarf-fortress.dwarf-fortress-full ];`.
>  #

Nice catch! Thanks
