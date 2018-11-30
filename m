From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 13:39:46 +0000
Message-ID: <51263.rc237862740@nixpkgs.nixlore.dev>
In-Reply-To: <51263.patch.66a8c691344e@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev> <51263.patch.66a8c691344e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#discussion_r237862740
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/lastfm.nix b/pkgs/development/libraries/gsignond/plugins/lastfm.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    PKG_CONFIG_GSIGNOND_GPLUGINSDIR = "${placeholder "out"}/lib/gsignond/gplugins";
>  
>    meta = with stdenv.lib; {
> -    description = "Plugin for the Accounts-SSO gSignOn daemon handles the Last.FM credentials.";
> +    description = "Plugin for the Accounts-SSO gSignOn daemon handles the Last.FM credentials";

`Last.FM Plugin for the gSignOn daemon`
or
`Plugin for the Accounts-SSO gSignOn daemon that handles Last.FM credentials`
