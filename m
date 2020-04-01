From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: fix build
Date: Wed, 01 Apr 2020 02:15:11 +0000
Message-ID: <83879.c606986364@nixpkgs.nixlore.dev>
In-Reply-To: <83879@nixpkgs.nixlore.dev>
References: <83879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83879#issuecomment-606986364
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I imagine some of the dependencies of `matterhorn` are in stackage, and some aren't, which is causing the problems you fixed here.

If you want to get all the non-stackage packages into stackage, that would help not having to fix this stuff in the future in nixpkgs.  Most things should "just work" in nixpkgs as long as the package is in stackage.
