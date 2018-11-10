From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] update some elementary thirdparty apps
Date: Sat, 10 Nov 2018 17:57:24 +0000
Message-ID: <49560.rc232460666@nixpkgs.nixlore.dev>
In-Reply-To: <49560.rc232452003@nixpkgs.nixlore.dev>
References: <49560@nixpkgs.nixlore.dev> <49560.rc232452003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560#discussion_r232460666
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/nasc/default.nix b/pkgs/applications/science/math/nasc/default.nix
> @@ -7,49 +7,39 @@
> [...]
>      rev = version;
> -    sha256 = "0p74953pdgsijvqj3msssqiwm6sc1hzp68dlmjamqrqirwgqv5aa";
> +    sha256 = "1rrp3djsv7lrgsqjn7x50msv0c5ffhz90lj1v11di0kp05m6q9j9";
>    };
>  
> -  patches = [
> -    # Install libqalculatenasc.so
> -    (fetchpatch {

@gebner I was actually confused as to where these patches were coming from. And everything worked fine without them so they were dropped.
