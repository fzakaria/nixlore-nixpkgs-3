From: "ahmedtd" <ahmedtd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Correct `wrapProgram` invocations
Date: Fri, 28 Apr 2017 20:27:57 +0000
Message-ID: <25183.c298098695@nixpkgs.nixlore.dev>
In-Reply-To: <25183@nixpkgs.nixlore.dev>
References: <25183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25183#issuecomment-298098695
X-GitHub-Login: ahmedtd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've worked up a fix, and tested it on `claws-mail`, `mate.mate-desktop`, and `emacs` (the original broken package that motivated the PR).  All three programs build and run, and all of the applications of `wrapProgram` look correct.

I think this PR needs to be reopened in order for the new commits to appear here, or I can open a new PR.
