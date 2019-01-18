From: "stephengroat" <stephengroat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: new providers + version bumps
Date: Fri, 18 Jan 2019 16:16:06 +0000
Message-ID: <52937.rc249100252@nixpkgs.nixlore.dev>
In-Reply-To: <52937.rc249099699@nixpkgs.nixlore.dev>
References: <52937@nixpkgs.nixlore.dev> <52937.rc249099699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52937#discussion_r249100252
X-GitHub-Login: stephengroat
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

from what i can tell, these providers weren't tagged with git versions for a long time (which prevented the `update-all` script from working).

I can remove these if needed, just saw that there were versioned now
