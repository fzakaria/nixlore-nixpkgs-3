From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Sat, 22 Oct 2016 17:52:51 +0000
Message-ID: <19231.c255543310@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-255543310
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed that this is an upstream issue, and should probably be raised there. Odd that you're experiencing it with both intel and modesetting. Is there good reason to believe that DRI2 is more stable in general? DRI3 certainly works fine for some users, is required for some features, is the default in other distros, and is easy enough to turn off, so considering the general shabby state of the intel driver the current state might be the best we can do.
