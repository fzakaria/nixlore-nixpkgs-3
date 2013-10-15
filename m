From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype with pulseaudio has no sound
Date: Tue, 15 Oct 2013 20:10:06 +0000
Message-ID: <788.c26367812@nixpkgs.nixlore.dev>
In-Reply-To: <788@nixpkgs.nixlore.dev>
References: <788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/788#issuecomment-26367812
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info about pulseaudio timer-based scheduling (which is disabled with tsched=0): http://0pointer.de/blog/projects/pulse-glitch-free.html

And a workaround for skype (instead of using tsched=0 which affects everyone): http://arunraghavan.net/2013/08/pulseaudio-4-0-and-skype/

Basically, `PULSE_LATENCY_MSEC=60 skype`.
