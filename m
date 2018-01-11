From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt5: 5.9.3 -> 5.10.0
Date: Thu, 11 Jan 2018 13:05:51 +0000
Message-ID: <33297.c356928478@nixpkgs.nixlore.dev>
In-Reply-To: <33297@nixpkgs.nixlore.dev>
References: <33297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33297#issuecomment-356928478
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw posts that they already shipped the 5.10 beta for kde neon.

Yes, but they haven't shipped any patches for Qt 5.10, which means it isn't ready. In fact, they just had to respin two packages in the Applications release today to patch for Qt 5.9.3, so they obviously aren't caught up yet.

> From what I can tell this increases the memory usage by almost 200mb causing the evaluator to hit the default heapsize limit.

There must be a bug in the package set; there is no way that adding O(10) packages should increase memory use that much!
