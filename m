From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: fix build and bump to version 2.9
Date: Fri, 25 Dec 2026 21:26:05 +0000
Message-ID: <607323.c8076799416@nixpkgs.nixlore.dev>
In-Reply-To: <607323@nixpkgs.nixlore.dev>
References: <607323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607323#issuecomment-8076799416
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think that the two commits are necessary as the first one changes the hash then the second one changes the hash again.

I would just make one single commit bumping the version, fixing the build is just an ancillary benefit.
