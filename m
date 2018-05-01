From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Tue, 01 May 2018 21:42:07 +0000
Message-ID: <38494.c385799504@nixpkgs.nixlore.dev>
In-Reply-To: <38494@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494#issuecomment-385799504
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij  libOnly here is definelly not use-flag.

Other question to all -- I had intention to split `daemon` part of pulseaudio from client binaries (to `daemon` and `bin` outputs respectively) -- does it a good idea, or too radical?  Then we can drop some useflags from pulseaudio -- extra dependencies (like jack/ffado) needed only for daemon, but not for client utilities like pactl/pacmd/....
