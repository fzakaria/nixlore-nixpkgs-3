From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fails to build on darwin
Date: Wed, 01 Jun 2016 01:14:14 +0000
Message-ID: <15881.c222866758@nixpkgs.nixlore.dev>
In-Reply-To: <15881@nixpkgs.nixlore.dev>
References: <15881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15881#issuecomment-222866758
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least CMake is documented. :smiley: Like CMake, autoconf and friends will let developers do any crazy-silly thing they want and we as packagers are doomed to never find the right setting to override it. Although, I think nobody who uses autoconf even knows how it works, so most developers are unlikely to do crazy stuff.

I think in this case I can just make the change I need to `cmakeFlags` locally in Qt builds. I got ahead of myself thinking that most builds would benefit from this. (They probably would.) It did not occur to me that somebody might actually know what they're doing!
