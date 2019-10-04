From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 04 Oct 2019 08:47:32 +0000
Message-ID: <36274.rc331399552@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173484660@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173484660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r331399552
X-GitHub-Login: wmertens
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

How about ``"you may set `sound.enable` to `false`."``?
