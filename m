From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 11 Nov 2016 14:49:00 +0000
Message-ID: <20128.rc87598723@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87568242@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87568242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87598723
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/riak-cs/stanchion.nix b/pkgs/servers/nosql/riak-cs/stanchion.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "stanchion-2.1.1";
> +
> +  buildInputs = [
> +    which unzip erlang pam git wget
> +  ];
> +
> +  src = srcs.stanchion;

Done!
