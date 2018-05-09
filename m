From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eid-mw 4.1.19 -> 4.4.1
Date: Wed, 09 May 2018 16:32:39 +0000
Message-ID: <40229.c387798452@nixpkgs.nixlore.dev>
In-Reply-To: <40229@nixpkgs.nixlore.dev>
References: <40229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40229#issuecomment-387798452
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to go to `staging-18.03` here since this does not involve a mass rebuild.

Since this is a backport of #40012, please open a new PR based on `release-18.03` and cherry-pick your original commits from `master` using `git cherry-pick -x` so we can trace their origin.

In the future, please mention in your original PR if it needs a backport to the stable release. In most cases, the person merging it can also backport without you opening a separate pull request.
