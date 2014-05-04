From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Sun, 04 May 2014 06:16:29 +0000
Message-ID: <2455.c42125325@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-42125325
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: depending on a broken package might be a problem as well.

Since there are lots of these messages, we might at least split them away (or add a checkbox to only show the regular evaluation errors). I stopped reading them long ago, as most seem useless, and moreover _always the same_. That's why I'd personally consider package evaluation just as another step of failing to build it, adding to "aborted", "dependency failed" and "build failed". That way it should be easier to watch the changes via the current "newly failing/succeeding" tabs.
