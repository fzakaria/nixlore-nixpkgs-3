From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: remove old versions
Date: Mon, 27 Apr 2020 10:54:24 +0000
Message-ID: <86112.rc415712317@nixpkgs.nixlore.dev>
In-Reply-To: <86112.patch.4cc520ba0fcb@nixpkgs.nixlore.dev>
References: <86112@nixpkgs.nixlore.dev> <86112.patch.4cc520ba0fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86112#discussion_r415712317
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -51,28 +51,8 @@ in rec {
> [...]
> -  };
> -
>    kops_1_16 = mkKops {
> -    version = "1.16.0";
> -    sha256 = "1b2lzf6b29rs5imbpqp8gnp3b511lk7jrm2f62y32gmx0gyjws6a";
> +    version = "1.16.1";
> +    sha256 = "08vy57ln0qar961sf9vbrh29f04qj5siqsfim1kqwvj5xrvwa39i";
>    };

We can afford to keep 2 versions I think. It makes updating scenarios a bit easier.
