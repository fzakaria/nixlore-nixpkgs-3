From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] x11vnc: 0.9.13 -> 0.9.15
Date: Tue, 16 Oct 2018 06:52:02 +0000
Message-ID: <48459.rc225415978@nixpkgs.nixlore.dev>
In-Reply-To: <48459@nixpkgs.nixlore.dev>
References: <48459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48459#discussion_r225415978
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/x11vnc/default.nix b/pkgs/tools/X11/x11vnc/default.nix
> @@ -1,34 +1,43 @@
> [...]
> +    owner = "LibVNC";
> +    repo = "x11vnc";
> +    rev = version;
> +    sha256 = "1a1b65k1hsy4nhg2sx1yrpaz3vx6s7rmrx8nwygpaam8wpdlkh8p";
>    };
>  
> +  nativeBuildInputs =
> +  [ autoreconfHook pkgconfig ];

please remove the line break here (can be written all in one line)
