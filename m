From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Fri, 02 Feb 2018 19:29:28 +0000
Message-ID: <33218.c362682665@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-362682665
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Recent nixpkgs got libva library updated from version 1.7.3 to version 2.0.0 [...]

This doesn't seem to be some systematic issue with the way we package Steam.

I think major version bumps that point to the same attribute should be made very carefully, but unfortunately, almost every time something breaks.

I don't think that libva is included in Steam runtime, but it's rather common for games to rely on packages outside of Steam runtime.
