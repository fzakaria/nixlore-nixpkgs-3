From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Wed, 04 Sep 2019 23:58:44 +0000
Message-ID: <67115.rc321025592@nixpkgs.nixlore.dev>
In-Reply-To: <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev> <67115.patch.e4c243d6a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#discussion_r321025592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,20 +1,22 @@
> [...]
> +  version = "7.6.0";
>  
>    src = fetchurl {
>      url = "https://dl.pstmn.io/download/version/${version}/linux64";
> -    sha256 = "47be1b955759520f3a2c7dcdecb85b4c52c38df717da294ba184f46f2058014a";
> -    name = "${pname}-${version}.tar.gz";
> +    sha256 = "sha256:03y82ydkj46l7dn35y944gnghbrrhc75y3yxdyidbh8fl3xvmlfv";
> +    name = "${name}.tar.gz";

Should be irrelevant
```suggestion
```
