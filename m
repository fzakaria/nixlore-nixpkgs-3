From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Add plasma-phone package
Date: Sat, 05 Sep 2020 11:29:10 +0000
Message-ID: <58370.rc483941818@nixpkgs.nixlore.dev>
In-Reply-To: <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
References: <58370@nixpkgs.nixlore.dev> <58370.patch.47b782b42f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58370#discussion_r483941818
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
> @@ -234,6 +234,14 @@
>        name = "plasma-browser-integration-5.14.5.tar.xz";
>      };
>    };
> +  # TODO: Change to use "${mirror}" once available

plasma-phone-components has releases in stable since 5.18, so now that #84542 is merged, you don't need to add anything to `srcs.nix`.
