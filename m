From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and update DSP packages
Date: Thu, 28 Jul 2016 14:35:26 +0000
Message-ID: <17215.c235913605@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215#issuecomment-235913605
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon we have some written guidelines on submitting changes to Nixpkgs, but no written guidelines on what is accepted and what is not. One example that is often discussed is older versions of packages, and there the guideline is "no older versions" in Nixpkgs, but there are exceptions.

In my opinion we shouldn't be interested in how much a package is really used or not but I know some others here have a different opinion. I think it is nice if it is available. What is relevant though is the cost of maintaining expressions. In this PR I am sure you would maintain the packages, so there is no issue there, but it does require some small labor by those with commit rights. 

These type of packages are for a small niche of users. Musnix is maintained outside of Nixpkgs and I think it would make sense to keep these packages outside of Nixpkgs as well.
