From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Wed, 13 May 2020 22:18:53 +0000
Message-ID: <76653.rc424763322@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r424763322
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-prelude/default.nix b/pkgs/development/libraries/agda/agda-prelude/default.nix
> @@ -1,23 +1,32 @@
> [...]
> -  src = fetchgit {
> -    url = "https://github.com/UlfNorell/agda-prelude.git";
> +  src = fetchFromGitHub {
> +    owner = "UlfNorell";
> +    repo = "agda-prelude";
>      rev = version;
> -    sha256 = "0iql67hb1q0fn8dwkcx07brkdkxqfqrsbwjy71ndir0k7qzw7qv2";
> +    sha256 = "16pysyq6nf37zk9js4l5gfd2yxgf2dh074r9507vqkg6vfhdj2w6";

```suggestion
    sha256 = "0brg61qrf8izqav80qpx77dbdxvlnsxyy0v7hmlrmhg68b5lp38y";
```
