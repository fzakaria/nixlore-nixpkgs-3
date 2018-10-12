From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitles-rs: init at 20180611
Date: Fri, 12 Oct 2018 06:40:53 +0000
Message-ID: <48139.rc224684034@nixpkgs.nixlore.dev>
In-Reply-To: <48139.patch.a9ba58f975e1@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev> <48139.patch.a9ba58f975e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139#discussion_r224684034
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subtitles-rs/default.nix b/pkgs/applications/video/subtitles-rs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "15gba9wdw2lprf00x7wvl7pwjg3sh50yvync0waf9b4945zw3b47";
> +  };
> +
> +  cargoSha256 = "1851zf4pyi2mj4kq3w16abqi9izr6q9vznf4ap4mnfhaaplbc4x0";
> +
> +  doCheck = false;
> +
> +  meta = {

Would you like to be the maintainer of this package?
