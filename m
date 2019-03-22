From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Add encouragement to review PRs
Date: Fri, 22 Mar 2019 19:52:29 +0000
Message-ID: <58098.c475758620@nixpkgs.nixlore.dev>
In-Reply-To: <58098@nixpkgs.nixlore.dev>
References: <58098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58098#issuecomment-475758620
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c 

> For me «what you tested» sounds like «what functionality you tested», but after @worldofpeace comment I understood this can honestly be perceived as «what package you tested» which is indeed of little use.

There's lots of PR's that touch multiple packages, such as updates of libraries, in which case it's important to know what was tested.

@worldofpeace 

> Do we have a reviewers template for package updates?
>
> Defining a set of things to do and what to look for can make it even clearer for someone to just jump in and start reviewing.

I'd definitely love for something like this to exist in the future, but until then I think such a simple encouragement in the PR template would be a good start.

> We will also get across what kind of quality we expect from reviewers.

At this point I'd rather have some reviews at all instead of people merging PR's with less and less testing (due to amount of them), causing more breakages in the end. I don't want to scare everybody away by indicating we only want quality reviews.
