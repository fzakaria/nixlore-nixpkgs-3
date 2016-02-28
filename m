From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils update to 2.23.2 breaks builds
Date: Sun, 28 Feb 2016 15:55:40 +0000
Message-ID: <909.c189893753@nixpkgs.nixlore.dev>
In-Reply-To: <909@nixpkgs.nixlore.dev>
References: <909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/909#issuecomment-189893753
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sorry about that. I thought we were branching March 1st, not today. And I've been rather busy with Hydra stuff lately.

But I do think we need to get GCC 5 in this release. We've been stuck at 4.9 for several releases now. And the release highlights currently list only one item: that we renamed firefox-wrapper to firefox. That's not much of a reason to upgrade...
