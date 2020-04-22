From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Improve backport instructions
Date: Wed, 22 Apr 2020 08:50:18 +0000
Message-ID: <85727.c617644299@nixpkgs.nixlore.dev>
In-Reply-To: <85727@nixpkgs.nixlore.dev>
References: <85727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85727#issuecomment-617644299
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I am not sure whether we should describe how to use `git`. While I can understand having a full set of instructions can be helpful to newcomers that are also somewhat unfamiliar with `git`, people use `git` differently. For example, I typically work with a detached HEAD, and push to `refs/heads/<somebranch>` without creating a local branch first.

I guess there are at least two audiences.

One is about people who either never looked into details of how to use git, or did look but did not like what they can see there. If you want us to produce any kind of consistency with git, give us a specific recommended workflow. Otherwise it might turn out we never care about some small thing and this thing is annoying to someone.

There are of course people who do have a preference about git workflows, but such people are much more likely to know whether a workflow produces indistinguishable PRs.

Do you mean that the current description is too strongly worded and thus might be uncomfortable to some people in the second group, or do you mean that there are contributors not matching either of descriptions?
