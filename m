From: "dustinlacewell" <dustinlacewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Mon, 25 Jan 2021 00:48:37 +0000
Message-ID: <71283.c766473645@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-766473645
X-GitHub-Login: dustinlacewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The instructions on the Wiki point to enabling some sink for pulseaudio: https://nixos.wiki/wiki/Bluetooth#Enabling_A2DP_Sink

But I have no idea how that's supposed to fit into the NixOS Jack Audio Infrastructure. My comment is observing that there's no information related to how to use a bluetooth audio devices (like speakers) with Jack.

Someone above mentioned they were trying to get bluetooth speakers working too.

> I've been experimenting further, with disabling pulseaudio, but that requires too much fine-tuning, my goal is a plug-and-play experience, and some apps or bluetooth speakers don't work at all.
Right now I'm setting up a minimal no-resampling system pulseaudio configuration with static alsa devices and bluetooth.
After that I'll be confident with releasing it.

> Expect a usable nixpkgs overlay, with batteries-included jackd, finally today!

Wondering how I can get in on that. I'm barely a novice at this stuff.
