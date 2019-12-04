From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pytest: 5.2.4 -> 5.3.1
Date: Wed, 04 Dec 2019 14:57:29 +0000
Message-ID: <74917.c561682379@nixpkgs.nixlore.dev>
In-Reply-To: <74917@nixpkgs.nixlore.dev>
References: <74917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74917#issuecomment-561682379
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the amount of breakage that pytest tends to produce, I tend to only consider updating it when it is required for something depending on the update.

This is far from perfect, but pytest updates are a pain otherwise.

So my personal guideline is: if someone needs an update, lets go for it, if it is an update just for an update, it might not be worth the effort (pytest is a build-time dependency, no impact on production systems, I would not have the same approach for software that actually run on production).
