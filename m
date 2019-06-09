From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mirrors: rename sourceforgejp to osdn
Date: Sun, 09 Jun 2019 21:51:27 +0000
Message-ID: <62878.rc291851819@nixpkgs.nixlore.dev>
In-Reply-To: <62878.patch.2840d0db8c8c@nixpkgs.nixlore.dev>
References: <62878@nixpkgs.nixlore.dev> <62878.patch.2840d0db8c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62878#discussion_r291851819
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kochi-substitute-naga10/default.nix b/pkgs/data/fonts/kochi-substitute-naga10/default.nix
> @@ -5,7 +5,7 @@ in
>  fetchzip {
>    name = "kochi-substitute-naga10-${version}";
>  
> -  url = "mirror://sourceforgejp/efont/5411/kochi-substitute-${version}.tar.bz2";
> +  url = "mirror://osdn/efont/efont/5411/kochi-substitute-${version}.tar.bz2";

This should only have one `efont/` right?
