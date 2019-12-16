From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Mon, 16 Dec 2019 15:22:53 +0000
Message-ID: <73564.rc358292996@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc347145482@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc347145482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r358292996
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -541,6 +541,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
>      fullName = "Notion modified LGPL";
>    };
>  
> +  npl1 = {
> +    url = "https://git.pixie.town/thufie/NPL";
> +    fullName = "Non-Violent Public License v1";

> So this is nonfree software by definition, but still, should we list it as nonfree when it still gives 3 out of the 4 freedoms for free software?

It should be listed as non-free, IMO. It’s authors clearly do not intend for it to be free, and it’s not up to us to decide that part of the license is meaningless and should be ignored.
