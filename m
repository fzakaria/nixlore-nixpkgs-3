From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update my packages
Date: Mon, 08 Apr 2019 05:59:00 +0000
Message-ID: <59127.rc272893943@nixpkgs.nixlore.dev>
In-Reply-To: <59127.rc272849309@nixpkgs.nixlore.dev>
References: <59127@nixpkgs.nixlore.dev> <59127.rc272849309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59127#discussion_r272893943
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
> @@ -1,20 +1,21 @@
> [...]
>      owner  = "octobanana";
>      rev    = "${version}";
> -    sha256 = "1gglv7hwszk09ywjq6s169cdzr77sjklj89k5p24if24v93yffpf";
> +    sha256 = "0hj7pwb93l4ahykmmr0665nq50jvwdq0aiaciz82225aw1cq939w";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake icu ];

Ah, that's the library for i18n ... maybe it works with that being only a normal buildInput, I will check in a moment.
