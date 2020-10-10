From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sat, 10 Oct 2020 13:46:42 +0000
Message-ID: <85550.rc502792448@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc502773004@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc502773004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r502792448
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +                     "--enable-lastfm"
> +                     "--with-pulseaudio"
> +                   ] ++ stdenv.lib.optional spotifySupport "--enable-spotify";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://ejurgensen.github.io/forked-daapd";

Applied.
