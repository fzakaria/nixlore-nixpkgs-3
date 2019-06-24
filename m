From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-protobuf: 2018-01-04 -> 1.3.1
Date: Mon, 24 Jun 2019 21:24:39 +0000
Message-ID: <63744.rc296921766@nixpkgs.nixlore.dev>
In-Reply-To: <63744.patch.6f7b5bbb472c@nixpkgs.nixlore.dev>
References: <63744@nixpkgs.nixlore.dev> <63744.patch.6f7b5bbb472c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63744#discussion_r296921766
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-protobuf/default.nix b/pkgs/development/tools/go-protobuf/default.nix
> @@ -1,19 +1,19 @@
> [...]
>      repo = "protobuf";
> -    sha256 = "19bkh81wnp6njg3931wky6hsnnl2d1ig20vfjxpv450sd3k6yys8";
> +    rev = "v${version}";
> +    sha256 = "15am4s4646qy6iv0g3kkqq52rzykqjhm4bf08dk0fy2r58knpsyl";
>    };
>  
> +  modSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +  subPackages = ["protoc-gen-go"];

is this really needed?
