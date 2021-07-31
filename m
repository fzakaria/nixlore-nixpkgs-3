From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pulseaudio: build with meson
Date: Sat, 31 Jul 2021 10:48:29 +0000
Message-ID: <68313.c890329026@nixpkgs.nixlore.dev>
In-Reply-To: <68313@nixpkgs.nixlore.dev>
References: <68313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68313#issuecomment-890329026
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 yes, the recent PulseAudio 15 release dropped support for Autotools: https://www.freedesktop.org/wiki/Software/PulseAudio/Notes/15.0/#autotoolsbuildsystemhavebeendropped

So we need to switch to Meson to update PulseAudio 15. Is someone up for that / already working on it?
(If not I might give it a shot soon but I'm not sure if I have enough time for it.)
