From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable sound support in the crack-attack game.
Date: Fri, 17 Feb 2017 21:16:42 +0000
Message-ID: <22905.c280768684@nixpkgs.nixlore.dev>
In-Reply-To: <22905@nixpkgs.nixlore.dev>
References: <22905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22905#issuecomment-280768684
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with
> /nix/store/[...]-SDL_mixer-1.2.12/include/SDL/SDL_mixer.h:27:23: fatal error: SDL_types.h: No such file or directory

Please consider enabling sandboxing to help eliminate implicit dependencies.
