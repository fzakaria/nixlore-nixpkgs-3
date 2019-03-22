From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Add encouragement to review PRs
Date: Fri, 22 Mar 2019 08:59:49 +0000
Message-ID: <58098.c475542078@nixpkgs.nixlore.dev>
In-Reply-To: <58098@nixpkgs.nixlore.dev>
References: <58098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58098#issuecomment-475542078
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think «test something, report what you tested» might be a good thing to try and see. We have previously seen questions whether all of the checklist items in the PR are mandatory (not sure if we have seen any PR with all of the items from the template checked!). I think once we have enouogh non-committer reviews to want trading quantity for consistency, we can try improving recommendations; I believe this moment is not yet now.

I think we should encourage at least a baseline of "I've done x things to test and because those were successful this can be merged" and that they've read what changes happened to the software and deduced that there's no breakages.
Without at least that it's very likely, for me personally, to ignore the review because I don't know what they've done to come to a conclusion.

And if they don't have access to the builder pasting the build output showing the success.
