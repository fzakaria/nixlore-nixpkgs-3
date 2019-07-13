From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Sat, 13 Jul 2019 14:56:15 +0000
Message-ID: <64686.c511128270@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-511128270
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BadDecisionsAlex I would assume this fix for you would be the same as the other ones.
Adding `libpulseaudio` to `rpath`.
