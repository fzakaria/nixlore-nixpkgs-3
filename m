From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Giada: initialize at 0.15.4
Date: Wed, 17 Jul 2019 01:46:30 +0000
Message-ID: <58233.rc304190285@nixpkgs.nixlore.dev>
In-Reply-To: <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev> <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233#discussion_r304190285
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        and electronic musicians. How does it work? Just pick up your channel,
> +        fill it with samples or MIDI events and start the show by using this
> +        tiny piece of software as a loop machine, drum machine, sequencer,
> +        live sampler or yet as a plugin/effect host.
> +      '';
> +      homepage = https://www.giadamusic.com;
> +      platforms = platforms.linux;
> +      license = lib.licenses.gpl3Plus;

remove `lib.`.
