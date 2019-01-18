From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: new providers + version bumps
Date: Fri, 18 Jan 2019 16:49:14 +0000
Message-ID: <52937.rc249112133@nixpkgs.nixlore.dev>
In-Reply-To: <52937.rc249099699@nixpkgs.nixlore.dev>
References: <52937@nixpkgs.nixlore.dev> <52937.rc249099699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52937#discussion_r249112133
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.txt b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
> @@ -7,7 +7,7 @@
>  #  <organisation>/<repo>                                         - include only the named repository.
> 
>  # include all terraform-providers
> -terraform-providers terraform-provider- terraform-provider-\\(azure-classic\\|scaffolding\\|google-beta\\|skytap\\)
> +terraform-providers terraform-provider- terraform-provider-\\(azure-classic\\|scaffolding\\)

google-beta is also desirable to have, not sure about skytap

they are pulling out all the beta features from the google provider and moving them into google-beta, but a lot of google feature stay in beta for a long time
