From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update quicklisp packages
Date: Thu, 17 Aug 2017 19:37:25 +0000
Message-ID: <27829.c323172949@nixpkgs.nixlore.dev>
In-Reply-To: <27829@nixpkgs.nixlore.dev>
References: <27829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27829#issuecomment-323172949
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, OK, change of plan. I think this is an improvement as-is, so I merge it and then override things manually and then apply the stuff I wanted to apply after this is merged.

Switching from ASDF dependencies to transitive ASDF dependencies seems to be a good idea, but can be done post-merge

`pgloader` seems to be already broken before merge, so this doesn't need to hold back the PR.
