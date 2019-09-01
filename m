From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.1 -> 0.29.0
Date: Sun, 01 Sep 2019 14:26:16 +0000
Message-ID: <67835.c526923569@nixpkgs.nixlore.dev>
In-Reply-To: <67835@nixpkgs.nixlore.dev>
References: <67835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67835#issuecomment-526923569
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage in rules_haskell is due to c4813515ca34e7f2aef73280646c94c4c1b0eb86 which is already in nixpkgs master. So I now consider that my current PR (update to 0.29.0) is not worse than the current status of bazel in nixpkgs.

I'll try to fix rules_haskell later and see if the fix leads to a change in nixpkgs.

@Profpatsch @kalbasit review please.
