From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: init at 0.4.1
Date: Tue, 07 Feb 2017 08:17:20 +0000
Message-ID: <22512.rc99764996@nixpkgs.nixlore.dev>
In-Reply-To: <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
References: <22512@nixpkgs.nixlore.dev> <22512.patch.70a7fe9d036e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22512#discussion_r99764996
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dateutils/default.nix b/pkgs/tools/misc/dateutils/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Virtual lighttable and darkroom for photographers";
> +    homepage = http://www.fresse.org/dateutils/;
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.paperdigits ];

did you add yourself to `lib/maintainers.nix`?
