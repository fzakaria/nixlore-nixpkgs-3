From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Sun, 17 Nov 2019 17:16:09 +0000
Message-ID: <73564.rc347148044@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc347145482@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc347145482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r347148044
X-GitHub-Login: jonringer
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

also, a license addition should be done in a separate commit
