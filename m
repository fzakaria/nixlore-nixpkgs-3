From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 0.9.3 -> 1.3.0 with vendored UI
Date: Fri, 26 Oct 2018 21:30:14 +0000
Message-ID: <49165.rc228670826@nixpkgs.nixlore.dev>
In-Reply-To: <49165.rc228609759@nixpkgs.nixlore.dev>
References: <49165@nixpkgs.nixlore.dev> <49165.rc228609759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49165#discussion_r228670826
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,22 +1,26 @@
> [...]
> +  version = "1.3.0";
>    rev = "v${version}";
>  
>    goPackagePath = "github.com/hashicorp/consul";
>  
> +  # Note: Currently only release tags are supported, because they have the Consul UI
> +  # vendored. See
> +  #   https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834

Done.
