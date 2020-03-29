From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: 1.14 -> 1.14.1
Date: Sun, 29 Mar 2020 15:26:07 +0000
Message-ID: <83689.c605653867@nixpkgs.nixlore.dev>
In-Reply-To: <83689@nixpkgs.nixlore.dev>
References: <83689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83689#issuecomment-605653867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems terranix is currently broken - it refers to a non-existing rev, which is why terraform-full fails to build in CI (but the other providers build, and I hope there's no major changes in that minor release).

I can cherry-pick ff2ea91 into this PR, but can also retarget to staging - your call.

Obviously, ff2ea91 shouldn't go to 20.03, though ;-)
