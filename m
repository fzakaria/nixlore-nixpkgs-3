From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 18:00:32 +0000
Message-ID: <83474.rc410383801@nixpkgs.nixlore.dev>
In-Reply-To: <83474.rc410383043@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.rc410383043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410383801
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pebble/default.nix b/pkgs/tools/admin/pebble/default.nix
> @@ -1,26 +1,27 @@
> [...]
>      owner = "letsencrypt";
>      repo = pname;
>      rev = version;
> -    sha256 = "10g6ivdxxp3632wk0gvmp75v9x668kchhmlczbsq8qnsc8sb8pwf";
> +    sha256 = "1piwzzfqsdx6s2niczzp4mf4r3qn9nfdgpn7882g52cmmm0vzks2";
>    };
>  
> +  modSha256 = "0n5s5y2gnz4lrla7a52lgmnzkqda1dblhnmv069zcvdfwmf79ac9";

I'm not too opinionated about it; but other people seem to be very against introducing any new `buildGoModule` things into `nixpkgs`
