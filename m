From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Fri, 19 Aug 2016 23:05:48 +0000
Message-ID: <12895.c241156540@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-241156540
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I bumped `glibc` to 2.24 in `staging` and since hydra had made little progress building `pr-12895` over the last 3 days I decided to cancel it to give more resources for staging to build.

Once we know that glibc 2.24 works, we can merge that (into `master` and) into `hardened-stdenv` and try to have hydra focus on building `pr-12895` then?
