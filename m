From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Fri, 14 Oct 2016 07:45:06 +0000
Message-ID: <19457.rc83372003@nixpkgs.nixlore.dev>
In-Reply-To: <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r83372003
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,54 +1,88 @@
> [...]
> +  name = "ponyc-0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "ponylang";
>      repo = "ponyc";
> -    rev = "4eec8a9b0d9936b2a0249bd17fd7a2caac6aaa9c";
> -    sha256 = "184x2jivp7826i60rf0dpx0a9dg5rsj56dv0cll28as4nyqfmna2";
> +    rev = "b3d7383399650a99e52bc3cf298c008f5b64a855";

`rev = version;`?
