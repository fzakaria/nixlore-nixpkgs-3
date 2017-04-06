From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Thu, 06 Apr 2017 15:52:00 +0000
Message-ID: <16922.c292218600@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-292218600
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, and thanks for the input.  With your explanations, it certainly makes sense why it's not enabled by default.  However, I still wonder if there is a way we can help beginners with this, since they're they ones most likely to need it and least likely to know about it.  Just today, there was [a post on the mailing list](http://lists.science.uu.nl/pipermail/nix-dev/2017-April/023379.html) where someone didn't know about this option until it was too late.

@edolstra Perhaps it would make sense to change `nixos-generate-config` to set this option to `true`, while keeping the default as `false`.  That way, people following the instructions for their first install would get it, while NixOps and such would not be impacted.  I'm happy to figure it out and send a PR if this is a good solution.
