From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update dead homepage links
Date: Fri, 07 Sep 2018 23:19:28 +0000
Message-ID: <46347.rc216108351@nixpkgs.nixlore.dev>
In-Reply-To: <46347.rc216107814@nixpkgs.nixlore.dev>
References: <46347@nixpkgs.nixlore.dev> <46347.rc216107814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46347#discussion_r216108351
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netselect/default.nix b/pkgs/tools/networking/netselect/default.nix
> @@ -15,11 +15,11 @@ stdenv.mkDerivation {
> [...]
> -    homepage = http://alumnit.ca/~apenwarr/netselect/;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/apenwarr/netselect;
>      description = "An ultrafast intelligent parallelizing binary-search implementation of \"ping\"";
> -    license = "BSD";
> -    platforms = stdenv.lib.platforms.linux;
> +    license = licences.bsd3;

How could that happen? Typing that line should be muscle memory by now ;)
