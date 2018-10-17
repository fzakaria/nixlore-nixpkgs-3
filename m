From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Wed, 17 Oct 2018 20:33:56 +0000
Message-ID: <48560.c430778753@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430778753
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, all the evaluation checks apply to all of nixpkgs -- not just the code the PR touches. This can cause sudden / weird breakage in PRs when someone pushes a bad commit. Slowly over time people are getting used to not pushing directly, and so the breakage happens less and less often. Hopefully after people get used to this restriction, we'll do even better.
