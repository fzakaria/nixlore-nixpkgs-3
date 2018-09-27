From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Thu, 27 Sep 2018 16:52:08 +0000
Message-ID: <47407.rc220999470@nixpkgs.nixlore.dev>
In-Reply-To: <47407.rc220925807@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev> <47407.rc220925807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#discussion_r220999470
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/providers/providers.txt b/pkgs/applications/networking/cluster/terraform/providers/providers.txt
> @@ -0,0 +1,13 @@
> [...]
> +# The accepted format (double escape all grep expresssions):
> +#  <organisation>         [grep-expression] [grep-v-expression]  - include all repositories in the organisation.
> +#                                                                   grep-expression:   filter repo matching the expression
> +#                                                                   grep-v-expression: filter repo not matching the expression
> +#  <organisation>/<repo>                                         - include only the named repository.
> +
> +# include all terraform-providers
> +terraform-providers terraform-provider- terraform-provider-azure-classic\\|terraform-provider-scaffolding

@Mic92 PTAL.
