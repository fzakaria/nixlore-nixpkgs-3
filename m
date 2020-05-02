From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth (bluez) + pulseaudio doesn't support hot swap audio
Date: Sat, 02 May 2020 07:12:35 +0000
Message-ID: <86441.c622772317@nixpkgs.nixlore.dev>
In-Reply-To: <86441@nixpkgs.nixlore.dev>
References: <86441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86441#issuecomment-622772317
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdedetrich also the output of `pactl list sink-inputs` is mostly interesting when there's a program that plays sound is running. I assume that's why it was empty.

> I don't think bluetooth with pulseaudio ever did this by default [1].
> 
> [1] https://wiki.archlinux.org/index.php/PulseAudio#Switch_on_connect

I agree and that's where I wanted to reach down to.
