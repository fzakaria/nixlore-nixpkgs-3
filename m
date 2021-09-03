From: "Riey" <Riey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Fri, 03 Sep 2021 15:03:41 +0000
Message-ID: <64686.c912605834@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-912605834
X-GitHub-Login: Riey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because spotifyd package doesn't include pulseaudio feature default you should override it

https://github.com/NixOS/nixpkgs/blob/3da1c959408f90cb9299d383e5e48a6b2cf13cb3/pkgs/applications/audio/spotifyd/default.nix#L1-L5
