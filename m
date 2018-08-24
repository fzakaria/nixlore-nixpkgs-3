From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Fri, 24 Aug 2018 01:53:13 +0000
Message-ID: <45493.rc212503320@nixpkgs.nixlore.dev>
In-Reply-To: <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212503320
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,37 @@
> [...]
> +      FaustLive is a standalone just-in-time Faust compiler. It tries to bring
> +      together the convenience of a standalone interpreted language with the
> +      efficiency of a compiled language. It's ideal for fast prototyping.
> +    '';
> +    homepage = http://faust.grame.fr/;
> +    license = licenses.gpl3;
> +  };
> +

Useless newline. It can be removed.
