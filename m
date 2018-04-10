From: "pedrolcl" <pedrolcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Tue, 10 Apr 2018 20:54:40 +0000
Message-ID: <33491.c380243313@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-380243313
X-GitHub-Login: pedrolcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no "libdrumstick-rt-eassynth.so" plugin there. And this is exactly the initial output plugin that vmpk instantiates by default. It is not build because the drumstick package is broken, very broken. It was not build probably because libpulse-simple (PulseAudio) was not found at build time of drumstick.
Until somebody fixes the drumstick package, I suggest you to wait.
