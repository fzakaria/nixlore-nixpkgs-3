From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Fri, 10 Jan 2020 19:44:02 +0000
Message-ID: <71976.rc365401121@nixpkgs.nixlore.dev>
In-Reply-To: <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev> <71976.patch.23d04f64892e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#discussion_r365401121
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-rs/default.nix b/pkgs/tools/misc/powerline-rs/default.nix
> @@ -1,28 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
>  
> -    sha256 = "1mxkw6ydnqjyplbki2j9pbnlhxmkw9qqw54443a3cjmn2g08jyzp";
> +    sha256 = "0rqlxxl58dpfvm2idhi0vzinraf4bgiapmawiih9wxs599fnhm3y";
>    };
>  
> -  cargoSha256 = "1d0f1c1vp1r9r3ic921xkcr59f4a45y2xbxm4gl6grhb9z6p5k7l";

I feel like having a standard cargoSha256 is preferable to having a 1600+ line generated-file
