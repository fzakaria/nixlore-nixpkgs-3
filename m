From: "krackout" <krackout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Wed, 12 Feb 2020 11:40:34 +0000
Message-ID: <79310.c585166223@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-585166223
X-GitHub-Login: krackout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same applies to my setup; latest Firefox, Nix package manager on Debian Linux, ALSA only system.
On Firefox's about:support page, Audio Backend: (remote error).
It seems that it looks for pulseaudio, which is the default sound backend for Firefox now.
Any way to install/build latest Firefox on Nix (package manager and NixOS) using ALSA?
