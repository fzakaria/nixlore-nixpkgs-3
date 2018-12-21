From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef/plugins: add the waveform seekbar plugin
Date: Fri, 21 Dec 2018 19:34:51 +0000
Message-ID: <52617.rc243673676@nixpkgs.nixlore.dev>
In-Reply-To: <52617.patch.b5ce05d507fc@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev> <52617.patch.b5ce05d507fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617#discussion_r243673676
X-GitHub-Login: jtojnar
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

Would you be willing to maintain this?
