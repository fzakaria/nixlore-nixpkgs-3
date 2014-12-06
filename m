From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless error message in nix-build
Date: Sat, 06 Dec 2014 14:22:00 +0000
Message-ID: <5240.c65898469@nixpkgs.nixlore.dev>
In-Reply-To: <5240@nixpkgs.nixlore.dev>
References: <5240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5240#issuecomment-65898469
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon please, your reply to @peti is rather aggressive in tone. This is github, not youtube.

Note that the end product of a nix-build is just a symlink to the result, so there will always be room in /tmp. The question is if it is desirable to have the normal API (create a result symlink in $PWD) suddenly change, I don't believe it is.

Your second solution, expanding the error message to suggest that the user check out nixpkgs somewhere else, makes a lot more sense and such a PR would most likely be accepted.
