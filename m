From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:03:09 +0000
Message-ID: <50747.rc235089083@nixpkgs.nixlore.dev>
In-Reply-To: <50747.rc234815795@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.rc234815795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235089083
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "2e215feaa9aebe104658c14d1820abdece7fb287";
> +    sha256 = "1bmfaxi3f4ppk9dp8zj5lllrkmzq3s04h066j9cqsm4v27vra6bg";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ alsaLib fftw flac.dev libjack2 lame
> +                  libmad libpulseaudio libsamplerate.dev libsndfile.dev libvorbis
> +                  portaudio qtbase wavepack ];

Fixed. Thanks!
