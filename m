From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libertinus: 6.6 -> 6.8
Date: Thu, 16 May 2019 08:57:51 +0000
Message-ID: <61556.rc284605430@nixpkgs.nixlore.dev>
In-Reply-To: <61556.patch.8f277d1c106c@nixpkgs.nixlore.dev>
References: <61556@nixpkgs.nixlore.dev> <61556.patch.8f277d1c106c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61556#discussion_r284605430
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  let
> -  version = "6.6";
> +  version = "6.8";
>  in fetchFromGitHub rec {
>    name = "libertinus-${version}";
>  
> -  owner  = "khaledhosny";
> +  owner  = "libertinus-fonts";

```suggestion
  owner  = "alif-type";
```
