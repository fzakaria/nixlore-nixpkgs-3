From: "janisz" <janisz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 02 Jan 2017 11:09:08 +0000
Message-ID: <21416.rc94309594@nixpkgs.nixlore.dev>
In-Reply-To: <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev> <21416.patch.7ebcada02028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#discussion_r94309594
X-GitHub-Login: janisz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/default.nix b/pkgs/applications/networking/cluster/mesos/default.nix
> @@ -2,34 +2,42 @@
> [...]
>      url = "mirror://apache/mesos/${version}/${name}.tar.gz";
> -    sha256 = "1hdh2wh11ck98ycfrxfzgivgk2pjl3638vkyw14xj7faj9qxjlz0";
> +    sha256 = "1hdjd4syyp88l0bnh88bhzvn9466ad2ysfp9pq3kwj3qzwg5jv8g";
>    };
>  
>    patches = [
>      # https://reviews.apache.org/r/36610/
> +    # TODO: is this still needed?

I think this patch is no longer needed since [https://reviews.apache.org/r/46730/](rb46730) was merged
