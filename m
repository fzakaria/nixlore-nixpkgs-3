From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: add wrapper testing for libGL
Date: Tue, 02 Jan 2018 11:55:04 +0000
Message-ID: <33213.c354751829@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213#issuecomment-354751829
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Sorry, I'm not sure if I'm supposed to tag you after I think I did all the changes you wanted.

*Edit:* I also just now noticed that the current wrapper does not pass-through the arguments. Adding that is probably a good idea, even though the steam binary doesn't seem to take any.
