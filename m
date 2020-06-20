From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut: 1.3.2->1.3.4
Date: Sat, 20 Jun 2020 09:48:11 +0000
Message-ID: <82626.rc443117794@nixpkgs.nixlore.dev>
In-Reply-To: <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
References: <82626@nixpkgs.nixlore.dev> <82626.patch.2341574d4ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82626#discussion_r443117794
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -1,12 +1,12 @@
> [...]
>    pname = "micronaut";
> -  version = "1.3.2";
> +  version = "1.3.4";
>  
>    src = fetchzip {
>      url = "https://github.com/micronaut-projects/micronaut-core/releases/download/v${version}/${pname}-${version}.zip";
> -    sha256 = "0jwvbymwaz4whw08n9scz6vk57sx7l3qddh4m5dlv2cxishwf7n3";
> +    sha256 = "0mddr6jw7bl8k4iqfq3sfpxq8fffm2spi9xwdr4cskkw4qdgrrpz";

```suggestion
    sha256 = "0jmj5xpj4invvpp289gh81vq7b4mmfhqb2h50yjn7wgdicyn295a";
```
