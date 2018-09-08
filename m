From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Unquote most URLs
Date: Sat, 08 Sep 2018 17:55:53 +0000
Message-ID: <46378.c419661234@nixpkgs.nixlore.dev>
In-Reply-To: <46378@nixpkgs.nixlore.dev>
References: <46378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46378#issuecomment-419661234
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The main reason in my opinion is consistency. Having all packages follow the same pattern is a lot less confusing for new users. Of course there is an almost infinite amount of ways you can package software, but IMO we should have some common ground for some parts. Maybe this PR isn't the proper location to discuss this and this is probably not the best time as well, as a new release is pretty close and there is more important stuff to do.
But these inconsistencies and "we'll refactor that one day"-things tend to add up and I always try to fix/refactor/… them ASAP.
