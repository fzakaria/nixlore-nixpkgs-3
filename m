From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio muted every time the headphone jack is plugged in with the Mac Mini 7,1
Date: Wed, 08 Jun 2016 08:53:57 +0000
Message-ID: <11540.c224529048@nixpkgs.nixlore.dev>
In-Reply-To: <11540@nixpkgs.nixlore.dev>
References: <11540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11540#issuecomment-224529048
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThomasMader like @vcunat said, pulseaudio uses different sound profiles whenever the headphone is plugged-in or not. It's very useful because most of the time you don't want to have the same volume on the loud speaker or banging in your ears. Sorry to ask but did you try to un-mute and push the volume up once the headphones where plugged?

Things that might help (with pulseaudio):
- output of `pactl info`
- right-click on the pa-applet to see what output is selected before/after plugging the jack
