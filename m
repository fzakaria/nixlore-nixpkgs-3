From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-beta: init at 2.5.8
Date: Tue, 07 May 2019 07:16:05 +0000
Message-ID: <61053.rc281499670@nixpkgs.nixlore.dev>
In-Reply-To: <61053.rc281370727@nixpkgs.nixlore.dev>
References: <61053@nixpkgs.nixlore.dev> <61053.rc281370727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61053#discussion_r281499670
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-beta/default.nix b/pkgs/applications/video/vokoscreen-beta/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postConfigure = ''
> +    substituteInPlace settings/QvkSettings.cpp --subst-var-by ffmpeg ${ffmpeg}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple GUI screencast recorder, using ffmpeg";
> +    homepage = http://linuxecke.volkoh.de/vokoscreen/vokoscreen.html;

yes, u r right
