From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Wed, 14 Jul 2021 20:55:07 +0000
Message-ID: <54387.c880203024@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-880203024
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm pretty sure that is a different issue than mine, unless perhaps PulseAudio was implicitly enabled somewhere in my config. My machines that had this issue were headless, and did not intentionally enable PulseAudio.

I would guess that PulseAudio is trying to manage the volume itself, and there might be some way of persistently adjusting it from within the PulseAudio settings.
