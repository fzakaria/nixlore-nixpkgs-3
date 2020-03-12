From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Thu, 12 Mar 2020 23:09:34 +0000
Message-ID: <82228.c598471566@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-598471566
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the discussions, and all the recent news about the CORVID-19 virus (that now forces me to work from home), I have been updating the testcases and processed the issues list. This resulted in a number of additional fixes and a couple of small documentation improvements.

The 1.8.0 release is now nearly finished. Actually: I don't expect to make any more changes for this release, but I want to have my usual validation process finished first. The testcases should all turn green very soon: https://hydra.nixos.org/jobset/node2nix/master#tabs-jobs

Tomorrow, I will do some tests with my own projects and a few non-public projects. This also gives some of the people who have reported issues time to respond to my fixes. (I typically ask people who reported problems to test their problematic case again with the development version)

If this finishes, I will publish version 1.8.0 and then we're ready to update Nixpkgs again (if it's still desired by the community to use the vanilla version). If that's desired, I can take care of doing the integration this upcoming weekend, and then this pull request can be closed.
