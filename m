From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Mon, 13 Jan 2020 02:16:11 +0000
Message-ID: <71283.c573486749@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-573486749
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, well, I had got night terrors because of the high dependency on pulseaudio and the double-resampling.
I've been experimenting further, with disabling pulseaudio, but that requires too much fine-tuning, my goal is a plug-and-play experience, and some apps or bluetooth speakers don't work at all.
Right now I'm setting up a minimal no-resampling system pulseaudio configuration with static alsa devices and bluetooth.
After that I'll be confident with releasing it.

Expect a usable nixpkgs overlay, with batteries-included jackd, finally today!
