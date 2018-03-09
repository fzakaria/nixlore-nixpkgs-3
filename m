From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:41:15 +0000
Message-ID: <36274.rc173484660@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173484660
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
> +  # `default` ALSA pcm and ctl to PulseAudio daemon.
> +  #
>    # hardware.pulseaudio.enable = true;
> +  #
> +  # Note that you don't need to enable PulseAudio daemon to get either
> +  # of sound playback or software sound mixing. It will out of the box
> +  # over ALSA. If you do want to run PulseAudio daemon, however, you
> +  # may safely disable `sound.enable`.

:+1:
