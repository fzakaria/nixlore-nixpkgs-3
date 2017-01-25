From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gbsplay: init at version 2016-12-17
Date: Wed, 25 Jan 2017 23:04:26 +0000
Message-ID: <22146.rc97900695@nixpkgs.nixlore.dev>
In-Reply-To: <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
References: <22146@nixpkgs.nixlore.dev> <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22146#discussion_r97900695
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gbsplay/default.nix b/pkgs/applications/audio/gbsplay/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +   makeFlagsArray = [ "tests=" ];
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "gameboy sound player";
> +    license = licenses.gpl1;
> +    maintainers = with maintainers; [ dasuxullebt ];

please add `platforms`
