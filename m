From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_14: 1.14 -> 1.14.1
Date: Thu, 02 Apr 2020 13:51:24 +0000
Message-ID: <83689.c607859692@nixpkgs.nixlore.dev>
In-Reply-To: <83689@nixpkgs.nixlore.dev>
References: <83689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83689#issuecomment-607859692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems terranix is currently broken - it refers to a non-existing rev, which is why terraform-full fails to build in CI (but the other providers build, and I hope there's no major changes in that minor release).
> 
> I can cherry-pick [ff2ea91](https://github.com/NixOS/nixpkgs/commit/ff2ea911b3051e3f2d1b44c3c8c966f5fb9be648) into this PR, but can also retarget to staging - your call.
> 
> Obviously, [ff2ea91](https://github.com/NixOS/nixpkgs/commit/ff2ea911b3051e3f2d1b44c3c8c966f5fb9be648) shouldn't go to 20.03, though ;-)

is terranix in nixpkgs?
