From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Giada: initialize at 0.15.4
Date: Mon, 25 Mar 2019 10:48:24 +0000
Message-ID: <58233.rc268581050@nixpkgs.nixlore.dev>
In-Reply-To: <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
References: <58233@nixpkgs.nixlore.dev> <58233.patch.b11c79cc760b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58233#discussion_r268581050
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/giada/default.nix b/pkgs/applications/audio/giada/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        and electronic musicians. How does it work? Just pick up your channel,
> +        fill it with samples or MIDI events and start the show by using this
> +        tiny piece of software as a loop machine, drum machine, sequencer,
> +        live sampler or yet as a plugin/effect host.
> +      '';
> +      homepage = https://www.giadamusic.com;
> +      platforms = platforms.linux;
> +      license = lib.licenses.gpl3;

```suggestion
      license = lib.licenses.gpl3Plus;
```

https://github.com/monocasual/giada/blob/251c67c3431b85ef3ac634e7348136cf8843b06d/src/main.cpp#L11-L14
