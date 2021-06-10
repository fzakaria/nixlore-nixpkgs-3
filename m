From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:06:04 +0000
Message-ID: <63097.rc649450217@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.f622095d9d6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649450217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wangle
> +    zlib
> +    zstd
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Facebook's branch of Apache Thrift";
> +    homepage = https://github.com/facebook/fbthrift;

```suggestion
    homepage = "https://github.com/facebook/fbthrift";
```
