From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use Pipewire to replace PulseAudio?
Date: Mon, 09 Nov 2020 03:36:20 +0000
Message-ID: <88596.c723734761@nixpkgs.nixlore.dev>
In-Reply-To: <88596@nixpkgs.nixlore.dev>
References: <88596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88596#issuecomment-723734761
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does have a module to let the pipewire server act as a fake pulseaudio server (pulse-bridge). I tried starting pipewire manually with that module enabled and lo and behold, discord, steam and all steam games I tried worked without any further involvement. ~~So what needs to be done is as described in #102514 : we need a nixos option that generates a pipewire config that enables pulse-bridge.~~
