From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-auth-ldap: Use the correct license
Date: Sun, 10 Feb 2019 16:18:06 +0000
Message-ID: <55525.rc255344109@nixpkgs.nixlore.dev>
In-Reply-To: <55525.patch.37469c3038eb@nixpkgs.nixlore.dev>
References: <55525@nixpkgs.nixlore.dev> <55525.patch.37469c3038eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55525#discussion_r255344109
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix b/pkgs/servers/tt-rss/plugin-auth-ldap/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Plugin for TT-RSS to authenticate users via ldap";
> -    license = licenses.gpl3;
> +    license = licenses.apache2;

Should be `license = licenses.asl20;`
