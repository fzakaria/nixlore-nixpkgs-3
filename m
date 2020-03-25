From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Wed, 25 Mar 2020 01:10:07 +0000
Message-ID: <83253.rc397553672@nixpkgs.nixlore.dev>
In-Reply-To: <83253.rc397061726@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.rc397061726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r397553672
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,30 +1,20 @@
> [...]
>      inherit rev;
> -    sha256 = "0r9wqxhgspgypvp9xdv931r8g28gjg9njdignp84rrbxljix25my";
> +    sha256 = "1q587d8aqfkwg4fymr56fnf038vkxbdqz5yilz96dzny27dhspj4";
>    };
>  
> -  preBuild = ''
> -    buildFlagsArray+=("-ldflags" "-X github.com/hashicorp/consul/version.GitDescribe=v${version} -X github.com/hashicorp/consul/version.Version=${version} -X github.com/hashicorp/consul/version.VersionPrerelease=")
> -  '';

Added lines back in because I don't have strong opinions.
