From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 23:56:32 +0000
Message-ID: <85744.rc415171427@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc415126721@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc415126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415171427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.unix;

>I think my concern is not worth the cost given what dreamer said so I hereby retract that suggestion.

It's an interesting suggestion, food for thought :)
