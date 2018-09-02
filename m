From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sun, 02 Sep 2018 22:26:03 +0000
Message-ID: <45886.c417964106@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417964106
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat certainly we should have concensus before doing anything, but I don't think "last-minute" depreciations are bad in and of themselves in that they are purely cautionary: there's no corresponding last minute action the user is forced to take.

The slight downside with a post-release deprecation is we effectively wait another cycle before doing anything. I.e people that only use stable wouldn't see it until 19.03, and I think we all agree that the minimum warning time before some breaking change should be counted for them, not the unstable users that get the head start.
