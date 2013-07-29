From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype with pulseaudio has no sound
Date: Mon, 29 Jul 2013 08:45:54 +0000
Message-ID: <788.c21706451@nixpkgs.nixlore.dev>
In-Reply-To: <788@nixpkgs.nixlore.dev>
References: <788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/788#issuecomment-21706451
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A related issue... skype is a 32-bit program; asound.conf includes an alsa module for pulseaudio, which will be only 64-bit in x86_64.
