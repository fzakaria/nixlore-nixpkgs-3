From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 24 Apr 2020 17:04:38 +0000
Message-ID: <85553.rc414728083@nixpkgs.nixlore.dev>
In-Reply-To: <85553.rc414399350@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev> <85553.rc414399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#discussion_r414728083
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.zrythm.org";
> +    description = "highly automated and intuitive digital audio workstation";
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

Thanks for your effort!
