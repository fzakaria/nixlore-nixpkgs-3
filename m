From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-modeling: Helios(3.6) -> Neon.1(4.6.1)
Date: Thu, 20 Oct 2016 15:41:06 +0000
Message-ID: <19721.rc84312160@nixpkgs.nixlore.dev>
In-Reply-To: <19721.patch.fcb0d376b66e@nixpkgs.nixlore.dev>
References: <19721@nixpkgs.nixlore.dev> <19721.patch.fcb0d376b66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19721#discussion_r84312160
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
> @@ -80,6 +80,23 @@ rec {
> [...]
> +        }
> +      else
> +        fetchurl {
> +          url = http://www.eclipse.org/downloads/download.php?r=1&nf=1&file=/technology/epp/downloads/release/neon/1a/eclipse-modeling-neon-1a-linux-gtk.tar.gz;
> +          sha1 = "fa0694a0b44e8e9c2301417f84dba45cf9ac6e61";
> +        };
> +  };
> +  eclipse_modeling_46 = eclipse-modeling-46; # backward compatibility, added 2016-10-20

I don't think we need "backwards compatibility" for something new :)
