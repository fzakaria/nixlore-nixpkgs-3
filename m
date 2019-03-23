From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Add encouragement to review PRs
Date: Sat, 23 Mar 2019 04:17:10 +0000
Message-ID: <58098.rc268381582@nixpkgs.nixlore.dev>
In-Reply-To: <58098.patch.4e398a325ea0@nixpkgs.nixlore.dev>
References: <58098@nixpkgs.nixlore.dev> <58098.patch.4e398a325ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58098#discussion_r268381582
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,3 +1,9 @@
> +<!--
> +
> +Currently nixpkgs has a lot of new incoming PRs, but not nearly enough people to review this constant stream. Even if you aren't a committer, we would appreciate a review from you, especially for package updates. Just testing the relevant package/service and leaving a comment saying what you tested, how you tested it and whether it worked would be great. See https://github.com/NixOS/nixpkgs/pulls for open PRs. Reviewing PRs isn't mandatory of course, but it would help out the committers immensely and make the average time-to-merge shorter for all of us. Thanks a lot if you do!

```suggestion
Currently nixpkgs has a lot of new incoming Pull Requests, but not nearly enough people to review this constant stream. Even if you aren't a committer, we would appreciate if you take time to review a few other PRs, especially for simple ones like package updates. Just testing the relevant package/service and leaving a comment saying what you tested, how you tested it and whether it worked would be great. See https://github.com/NixOS/nixpkgs/pulls for open PRs. Reviewing PRs isn't mandatory of course, but it would help out the committers immensely and make the average time-to-merge shorter for all of us. Thanks a lot if you do!
```
