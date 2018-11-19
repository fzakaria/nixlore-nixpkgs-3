From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Mon, 19 Nov 2018 23:02:32 +0000
Message-ID: <50747.rc234814996@nixpkgs.nixlore.dev>
In-Reply-To: <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.patch.97d85b839a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r234814996
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, cmake
> +, alsaLib, fftw, flac, lame, libjack2, libmad, libpulseaudio
> +, libsamplerate, libsndfile, libvorbis, portaudio, qtbase, wavepack

```suggestion
, libsamplerate, libsndfile, libvorbis, portaudio, qtbase, wavpack
```
