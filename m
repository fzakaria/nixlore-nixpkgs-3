From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 10 Jun 2021 19:05:32 +0000
Message-ID: <63097.rc649449925@nixpkgs.nixlore.dev>
In-Reply-To: <63097.patch.eb5699449dfe@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev> <63097.patch.eb5699449dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097#discussion_r649449925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rsocket-cpp/default.nix b/pkgs/development/libraries/rsocket-cpp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    glog
> +    google-gflags
> +    openssl
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "C++ implementation of RSocket";
> +    homepage = https://github.com/rsocket/rsocket-cpp;

```suggestion
    homepage = "https://github.com/rsocket/rsocket-cpp";
```
