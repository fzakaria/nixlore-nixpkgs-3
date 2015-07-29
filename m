From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: confusion using JACK with PulseAudio
Date: Wed, 29 Jul 2015 05:35:02 +0000
Message-ID: <9036.c125848550@nixpkgs.nixlore.dev>
In-Reply-To: <9036@nixpkgs.nixlore.dev>
References: <9036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9036#issuecomment-125848550
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK this looks like an upstream bug:
- https://github.com/pulseaudio/pulseaudio/blob/master/src/modules/jack/module-jack-sink.c#L375
- https://github.com/pulseaudio/pulseaudio/blob/master/src/modules/jack/module-jack-source.c#L322

I'll send a patch to PulseAudio.
