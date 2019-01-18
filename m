From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: new providers + version bumps
Date: Fri, 18 Jan 2019 16:14:34 +0000
Message-ID: <52937.rc249099699@nixpkgs.nixlore.dev>
In-Reply-To: <52937.patch.4e60afdc5ef2@nixpkgs.nixlore.dev>
References: <52937@nixpkgs.nixlore.dev> <52937.patch.4e60afdc5ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52937#discussion_r249099699
X-GitHub-Login: Mic92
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

Do you know why those where disabled in the first place?
