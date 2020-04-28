From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmsu: 0.7.4 -> 0.7.5
Date: Tue, 28 Apr 2020 21:54:08 +0000
Message-ID: <86183.rc416947071@nixpkgs.nixlore.dev>
In-Reply-To: <86183.patch.f08904b2f7e2@nixpkgs.nixlore.dev>
References: <86183@nixpkgs.nixlore.dev> <86183.patch.f08904b2f7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86183#discussion_r416947071
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/tmsu/default.nix b/pkgs/tools/filesystems/tmsu/default.nix
> @@ -1,55 +1,33 @@
> [...]
>      repo = "tmsu";
>      rev = "v${version}";
> -    sha256 = "1g9gxlll2g4qkqbrshq3888sy1lgw6p5dvcrl5qyh6w73yimi1cq";
> +    sha256 = "0834hah7p6ad81w60ifnxyh9zn09ddfgrll04kwjxwp7ypbv38wq";
>    };
>  
> -  buildInputs = [ go fuse ];
> +  goDeps = ./deps.nix;

I think you forgot to check this file in.
