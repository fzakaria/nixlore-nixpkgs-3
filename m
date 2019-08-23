From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: 4.1.4 -> 4.2
Date: Fri, 23 Aug 2019 13:33:50 +0000
Message-ID: <67205.c524317107@nixpkgs.nixlore.dev>
In-Reply-To: <67205@nixpkgs.nixlore.dev>
References: <67205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67205#issuecomment-524317107
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, it builds on all three platforms now :)
(The fix for AArch64 isn't that great tbh, but it'll work for now and its definitely better than a broken package IMO)

I'll merge it as my manual tests where fine so far (tested all three binaries, playing videos, transcoding videos, etc.).
