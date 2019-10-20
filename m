From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waon: init at 0.11
Date: Sun, 20 Oct 2019 19:52:22 +0000
Message-ID: <71462.rc336794061@nixpkgs.nixlore.dev>
In-Reply-To: <71462.patch.591b5a988225@nixpkgs.nixlore.dev>
References: <71462@nixpkgs.nixlore.dev> <71462.patch.591b5a988225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71462#discussion_r336794061
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/waon/default.nix b/pkgs/applications/audio/waon/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Wave-to-Notes transcriber";
> +    homepage = https://kichiki.github.io/WaoN/;
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.puckipedia ];
> +    platforms = platforms.unix;

Does it build only on this platforms?
