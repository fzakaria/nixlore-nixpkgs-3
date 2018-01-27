From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxinator: 0.10.0 -> 0.10.1
Date: Sat, 27 Jan 2018 13:06:00 +0000
Message-ID: <34328.rc164271440@nixpkgs.nixlore.dev>
In-Reply-To: <34328.patch.b77b0d1b046e@nixpkgs.nixlore.dev>
References: <34328@nixpkgs.nixlore.dev> <34328.patch.b77b0d1b046e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34328#discussion_r164271440
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmuxinator/default.nix b/pkgs/tools/misc/tmuxinator/default.nix
> @@ -8,8 +8,8 @@ buildRubyGem rec {
>    inherit ruby;
>    name = "${gemName}-${version}";
>    gemName = "tmuxinator";
> -  version = "0.10.0";
> -  source.sha256 = "199pq15qknpcafw8ryb9kk1jsrwnncg6k5l9d4n0nmms4knxlqlf";
> +  version = "0.10.1";
> +  source.sha256 = "0rjy2glqwbz07ci0snycq19myfczd2pry2iw4g0nqsw37wclm1vi";

Can any of the dependencies listed below also be updated?
