From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: enable by default in NixOS if sound is enabled
Date: Tue, 12 Sep 2017 06:38:40 +0000
Message-ID: <29250.c328753639@nixpkgs.nixlore.dev>
In-Reply-To: <29250@nixpkgs.nixlore.dev>
References: <29250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29250#issuecomment-328753639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange I cannot remember having configured something with pulseaudio except enabling it - Am I just lucky for the last 5 years?
Some ignorant question of mine since I did not use ALSA for a while:

- Most laptops have at least 2 "soundcards" these days for HDMI and analog audio. Is switching between both easily possible?
- Can ALSA in the configuration we have on NixOS set the volume level per application?
- What about Bluetooth headset support for ALSA these days?

The network feature of pulseaudio is really cool btw - and it is not enabled by default. We have a Raspberry attached to the sound system and to play music on it, you just can use any pulseaudio application like that: `PULSE_SERVER=<IP> mpv <FILE>`

Is it documented in our manual how to enable pulseaudio? I think this is what we should at least do.
