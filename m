From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef/plugins: add the waveform seekbar plugin
Date: Sat, 22 Dec 2018 06:39:57 +0000
Message-ID: <52617.rc243727929@nixpkgs.nixlore.dev>
In-Reply-To: <52617.rc243673676@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev> <52617.rc243673676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617#discussion_r243727929
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform.nix b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Waveform Seekbar plugin for DeaDBeeF audio player";
> +    homepage = https://github.com/cboxdoerfer/ddb_waveform_seekbar;
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.jtojnar ];

Probably not. But it doesn't need an active maintaining, I believe.
