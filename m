From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxkit: 2017-07-08 -> 0.7
Date: Thu, 25 Jul 2019 08:57:33 +0000
Message-ID: <65359.rc307186502@nixpkgs.nixlore.dev>
In-Reply-To: <65359.patch.e65244ee568e@nixpkgs.nixlore.dev>
References: <65359@nixpkgs.nixlore.dev> <65359.patch.e65244ee568e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65359#discussion_r307186502
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/default.nix b/pkgs/development/tools/misc/linuxkit/default.nix
> @@ -1,29 +1,29 @@
> [...]
>  
>    goPackagePath = "github.com/linuxkit/linuxkit";
>  
>    src = fetchFromGitHub {
>      owner = "linuxkit";
>      repo = "linuxkit";
> -    inherit rev;
> +    rev = "4f4f7feae125e1b2796806fff708fd3ac9c20657";

```suggestion
    rev = "v${version}";
```
