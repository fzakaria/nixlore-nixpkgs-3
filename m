From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Wed, 15 Mar 2017 21:48:19 +0000
Message-ID: <23929.rc106291312@nixpkgs.nixlore.dev>
In-Reply-To: <23929.patch.b052a3629463@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.patch.b052a3629463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106291312
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1,17 +1,44 @@
>  rec {
>  
> -  # Identity function.
> +  /* The identity function
> +     For when you need a function that does “nothing”.
> +
> +     Type: id :: a -> a

Is that a new idiom? I don't remember seeing other functions being described by their types.

If it's a new introduction, can I suggest always putting it right next to the function definition?
