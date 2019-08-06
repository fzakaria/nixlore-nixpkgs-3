From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Tue, 06 Aug 2019 15:14:30 +0000
Message-ID: <64686.c518714318@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-518714318
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using 1.0.96.181, it does not work with Pulse. It works fine if I explicitly set `hardware.pulseaudio.enable = false` (to override Gnome's activation of pulse)
It's a huge pain though because swapping applications between my headphones and speakers is miserable with Alsa :(
