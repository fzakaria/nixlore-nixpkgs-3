From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorntime: 0.3.7.2 -> 0.3.8-3
Date: Sat, 05 Sep 2015 13:08:45 +0000
Message-ID: <8819.c137952657@nixpkgs.nixlore.dev>
In-Reply-To: <8819@nixpkgs.nixlore.dev>
References: <8819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8819#issuecomment-137952657
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, finally got everything worked out. This doesn't build everything from source, like it would do when I started this PR, but it uses the distributed package from Popcorntime and combines that with nwjs from NixOS. This way, things work. :tada:

Also, Popcorntime depends on nwjs 0.12, so I've added that as a separate commit. Let me know if I should squash these 2 before it can be merged.

I've also removed the fromCi stuff, since that is not needed anymore.

@domenkozar Yes, it's ready now.
