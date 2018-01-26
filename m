From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meme: init at 2017-09-10
Date: Fri, 26 Jan 2018 20:49:11 +0000
Message-ID: <34299.rc164218616@nixpkgs.nixlore.dev>
In-Reply-To: <34299.rc164209757@nixpkgs.nixlore.dev>
References: <34299@nixpkgs.nixlore.dev> <34299.rc164209757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34299#discussion_r164218616
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line utility for creating image macro style memes";
> +    homepage = "https://github.com/nomad-software/meme";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.fgaz ];
> +    platforms = platforms.linux;

I don't have a mac to test it with. Should I set it to darwin too and try to trigger a build like you did?

edit: doing it
