From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Thu, 16 Mar 2017 13:40:03 +0000
Message-ID: <23929.rc106418402@nixpkgs.nixlore.dev>
In-Reply-To: <23929.rc106291312@nixpkgs.nixlore.dev>
References: <23929@nixpkgs.nixlore.dev> <23929.rc106291312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929#discussion_r106418402
X-GitHub-Login: Profpatsch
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

It’s a style I copied from `lib/attrsets`.
Doing that in a consistent manner will greatly help with generating docs.
