From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: init at 1.2.0.2
Date: Mon, 13 Aug 2018 17:51:22 +0000
Message-ID: <44961.rc209700058@nixpkgs.nixlore.dev>
In-Reply-To: <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
References: <44961@nixpkgs.nixlore.dev> <44961.patch.69e96f65ed8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44961#discussion_r209700058
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ] ++ stdenv.lib.optional pulseaudioSupport libpulseaudio;
> +
> +  meta = {
> +    description = "Mycroft's TTS engine, based on CMU's Flite (Festival Lite)";
> +    homepage = https://mimic.mycroft.ai/;
> +    license = stdenv.lib.licenses.free;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ "Andy Chun <andy@lolc.at>" ];

Please add yourself to `maintainers/maintainers-list.nix` instead.
