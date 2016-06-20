From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio muted every time the headphone jack is plugged in with the Mac Mini 7,1
Date: Mon, 20 Jun 2016 11:04:19 +0000
Message-ID: <11540.c227113049@nixpkgs.nixlore.dev>
In-Reply-To: <11540@nixpkgs.nixlore.dev>
References: <11540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11540#issuecomment-227113049
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, @vcunat: You might be right about the separate volume controls but for me it seems to be the other way around.

I now check the state of the audio output via the pa-applet and when nothing is plugged in, the headphones are selected as the audio output device.
As soon as I plug something in the internal Speaker is selected.
So it is exactly the other way around.
I just triggered a system update to 16.03. Will try again with this last release and report back.
