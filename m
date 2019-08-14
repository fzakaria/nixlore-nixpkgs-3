From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Wed, 14 Aug 2019 11:27:51 +0000
Message-ID: <63922.rc313826668@nixpkgs.nixlore.dev>
In-Reply-To: <63922.rc309626981@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev> <63922.rc309626981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#discussion_r313826668
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sslsplit/default.nix b/pkgs/tools/networking/sslsplit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "1zl6058ls591w3qizzgns8nb9d0n7mwygda2l3wis9jlfzj92mis";
> +  };
> +
> +  buildInputs = [ openssl libevent libpcap libnet zlib ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"

I have created a patch from current HEAD and modified the nix file.
