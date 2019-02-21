From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: missing sensor.mqtt in component-packages.nix
Date: Thu, 21 Feb 2019 18:23:30 +0000
Message-ID: <55958.c466109948@nixpkgs.nixlore.dev>
In-Reply-To: <55958@nixpkgs.nixlore.dev>
References: <55958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55958#issuecomment-466109948
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am happy you could reproduce this!

Still, I don't see any line for `sensor.mqtt` in the `channels/nixos-unstable` (but I see it in the `channels/nixos-18.09`), which I think it will lead to problems when it will be merged, no ?

What I still find strange, is that the referred file in my original error is from `unstable`...

Is this making any sense ?
