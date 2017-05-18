From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilers should be supported better/more available
Date: Thu, 18 May 2017 15:55:47 +0000
Message-ID: <24899.c302448449@nixpkgs.nixlore.dev>
In-Reply-To: <24899@nixpkgs.nixlore.dev>
References: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899#issuecomment-302448449
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nagisa I've been doing a ton of work on cross compilation lately. I've also tried to document things in a new cross compilation section of the manual. I would like rust to eventually leverage this (https://github.com/mozilla/nixpkgs-mozilla/issues/26 for example). Any feedback would be much appreciated.

I do agree that being able to get some tools without reevaluating all of nixpkgs would be nice, but not sure how to support both ideoms well without greatly complicating things. Turning `targetPlatform` into `targetPlatforms` might move things in the right direction.
