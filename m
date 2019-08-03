From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Sat, 03 Aug 2019 11:24:25 +0000
Message-ID: <65602.c517917363@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517917363
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe detect an available pulseaudio daemon at runtime

Please don't. There is no pulseaudio daemon running on my system, since I only use it over the network.

Has anyone without pulseaudio tested what happens with my patch? Did they actually drop support for plain ALSA?
