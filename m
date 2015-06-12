From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 12:01:19 +0000
Message-ID: <8299.c111468678@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-111468678
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ValveSoftware/steam-runtime/blob/master/packages.txt

This is the list of packages. Ouch, it's huge (and we certainly don't want things like libappindicator). Maybe one-by-one would be better after all...
Another idea is to look though it, pick "most common ones" (like all SDL/SDL2 libraries) and add only those.
