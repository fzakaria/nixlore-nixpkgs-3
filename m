From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yasr: init at 0.6.9
Date: Tue, 28 Feb 2017 09:53:24 +0000
Message-ID: <23188.rc103414941@nixpkgs.nixlore.dev>
In-Reply-To: <23188.rc103090838@nixpkgs.nixlore.dev>
References: <23188@nixpkgs.nixlore.dev> <23188.rc103090838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23188#discussion_r103414941
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yasr/30_conf b/pkgs/applications/audio/yasr/30_conf
> @@ -0,0 +1,22 @@
> [...]
> +@@ -55,13 +55,13 @@ cursor tracking=full
> + #synthesizer=doubletalk
> + #synthesizer=bns
> + #synthesizer=apollo
> +-synthesizer=emacspeak server
> +-#synthesizer=speech dispatcher
> ++#synthesizer=emacspeak server
> ++synthesizer=speech dispatcher

Yes, you're right about 'shell'. To be honest I just took the patch from the debian yasr package. I need to figure out what synthesizer would be preferred in nixos (at least, eflite and freetts do not seem to work out of box).
