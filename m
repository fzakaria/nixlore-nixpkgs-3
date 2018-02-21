From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pulseaudio by default, if sound is enabled
Date: Wed, 21 Feb 2018 22:33:46 +0000
Message-ID: <35292.c367500079@nixpkgs.nixlore.dev>
In-Reply-To: <35292@nixpkgs.nixlore.dev>
References: <35292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35292#issuecomment-367500079
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it is not, but sincerely I hope this is a joke or just trolling of the OSS community.

> first they came for pulseaudio by default in firefox
> then they came for pulseaudio by default in the whole os
> then they proposed to disable sound by default if you don't use pulseaudio

**DIDN'T I TELL YOU EXACTLY THIS WOULD HAPPEN?**

Now, @Mic92, @lheckemann, @gebner and @7c6f434c, do you see the point behind arguing about #29250, #35005 and #35041?

In short: strongly against this.

Before proceeding, can, please, someone from the PA camp address the following question I've been putting around these threads for a while now (this exact form is from #35041)

> Apps that can use both ALSA and pulseaudio generally don't need libpulseaudio even when you run pulseaudio daemon. They'll happily play sound through ALSA and pulseaudio daemon will happily take its audio from ALSA.
> 
> hardware.pulseaudio disabled? You get sound via ALSA.
> hardware.pulseaudio enabled? You get sound via ALSA -> pulseaudio adapter.
> 
> Why do we need to build anything with libpulseaudio again? (Except some apps by crazy people which should be resolved on case-by-case basis.)

As for the crazy apps we now have `libpressureaudio` which you can link against to give PA-API to the crazy people in 5% of the code of PA, and without any daemons.

PulseAudio should not exist. Full stop.
