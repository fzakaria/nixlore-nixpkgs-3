From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QT5.6: Fixes compile error with wrong LD env variable
Date: Mon, 07 Aug 2017 09:43:47 +0000
Message-ID: <27940.c320619312@nixpkgs.nixlore.dev>
In-Reply-To: <27940@nixpkgs.nixlore.dev>
References: <27940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27940#issuecomment-320619312
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it finally should work! First I hard $GCC and replaced that with $CC, but it needed to be $CXX. :) On my laptop it compiled now with my latest commit.
