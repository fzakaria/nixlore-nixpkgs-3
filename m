From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siji: init at 2016-05-14
Date: Mon, 30 Jan 2017 10:28:10 +0000
Message-ID: <22283.rc98412458@nixpkgs.nixlore.dev>
In-Reply-To: <22283.rc98371406@nixpkgs.nixlore.dev>
References: <22283@nixpkgs.nixlore.dev> <22283.rc98371406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22283#discussion_r98412458
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/siji/default.nix b/pkgs/data/fonts/siji/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  name = "siji-${date}";
> +  date = "2016-05-14";

Ok, I think 14 is fine, as that's a day the commit was made (in the author's timezone)
