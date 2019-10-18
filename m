From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotifyd service doesn't work
Date: Fri, 18 Oct 2019 22:42:06 +0000
Message-ID: <71362.c543988015@nixpkgs.nixlore.dev>
In-Reply-To: <71362@nixpkgs.nixlore.dev>
References: <71362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71362#issuecomment-543988015
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl Sorry was vague. It seems it's trying to play audio with pulseaudio.
The rough idea was getting a minimal case not related to spotifyd, by using `paplay` to play something as the `spotifyd` user. (some output from there maybe, to find out what home directory pulseaudio talking about?)
