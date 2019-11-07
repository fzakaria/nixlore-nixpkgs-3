From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Port test to python
Date: Thu, 07 Nov 2019 19:03:15 +0000
Message-ID: <72897.rc343820526@nixpkgs.nixlore.dev>
In-Reply-To: <72897.patch.25c25060951e@nixpkgs.nixlore.dev>
References: <72897@nixpkgs.nixlore.dev> <72897.patch.25c25060951e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72897#discussion_r343820526
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
> @@ -44,74 +47,85 @@ let
>    };
>  in
>  {
> -  name = "cassandra-ci";
> +  name = "cassandra";
> +  meta = {
> +    maintainers = with lib.maintainers; [ johnazoidberg ];
> +  }

```suggestion
  };
```
