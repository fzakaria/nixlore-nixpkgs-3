From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Tue, 13 Apr 2021 06:30:41 +0000
Message-ID: <24984.c818476878@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-818476878
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDL2 builds broken .la files, saying the application should look for a `.a` in `/nix/store/xxx/lib` instead of a `.dll` in `/nix/store/xxx/bin`.

@leo60228 Do you know of a fix for this? I'm currently x-compiling SDL2 to mingwW64 (for use with the Haskell sdl2 bindings), and I'm getting errors that may be caused by this (Haskell build cannot find `SDL2` and `SDL2main`)
