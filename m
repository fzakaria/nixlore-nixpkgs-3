From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple application with haskell and sdl2 segfaults
Date: Sun, 13 May 2018 13:10:43 +0000
Message-ID: <39965.c388625734@nixpkgs.nixlore.dev>
In-Reply-To: <39965@nixpkgs.nixlore.dev>
References: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-388625734
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ocharles I'm not quite sure I understand. I think yes..? (How could it be otherwise?)

@matthewbauer strangely enough, this now outputs:
```
Renderer.hs: SDLCallFailed {sdlExceptionCaller = "SDL.Video.createRenderer", sdlFunction = "SDL_CreateRenderer", sdlExceptionError = "Couldn't find matching render driver"}
```
