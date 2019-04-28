From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: init at 2.0.0
Date: Sun, 28 Apr 2019 16:41:40 +0000
Message-ID: <60346.rc279202254@nixpkgs.nixlore.dev>
In-Reply-To: <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
References: <60346@nixpkgs.nixlore.dev> <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60346#discussion_r279202254
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    description = "An audio plugin host";
> +    longDescription = ''
> +      It currently supports LADSPA (including LRDF), DSSI, LV2, VST2/3
> +      and AU plugin formats, plus GIG, SF2 and SFZ file support.
> +      It uses JACK as the default and preferred audio driver but also
> +      supports native drivers like ALSA, DirectSound or CoreAudio.
> +    '';
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```
