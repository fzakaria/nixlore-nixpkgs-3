From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Thu, 04 Apr 2019 04:06:42 +0000
Message-ID: <58834.rc272010862@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r272010862
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,41 @@
> [...]
> -  version = "5.11.3";
> -
> -  outputs = [ "dev" "out" "static" "bin" ];
> +  version = "5.18.3";
>  
>    src = fetchFromGitHub {
>      owner = "facebook";
>      repo = "rocksdb";

```suggestion
    repo = pname;
```
