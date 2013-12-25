From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aegisub: New Package
Date: Wed, 25 Dec 2013 15:41:09 +0000
Message-ID: <1400.c31201014@nixpkgs.nixlore.dev>
In-Reply-To: <1400@nixpkgs.nixlore.dev>
References: <1400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1400#issuecomment-31201014
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script says `PulseAudio:            no`. Do you know what pulseaudio support brings?

I am running with `hardware.pulseaudio.enable = true;` and I got audio working in aegisub, so I guess it's not a critical thing.
