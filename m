From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Fri, 11 Mar 2016 20:23:55 +0000
Message-ID: <10851.c195534032@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-195534032
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not answering for a long while, I got discouraged by a contributor claiming that they were not going to improve their patches because this work is not going to happen any time soon.  
Thus, I changed my approach to make sure we can blame every package which is adding additional security issues.

I continued the branch that I started and from where it was based (back in november).  I stepped down compared to my initial attempt, which was to fix the world.  Now I am aiming at making sure we can have a working infrastructure, and incrementally improve the state of security.

So far I managed to make 2 important steps forward:
- Generate a list of insecure packages, which can be checked in Nix.
- Add a test case which verifies that security fixes are working as expected.

The test case is working as expected, and caught a minor flaw in my current implementation, which should not be too hard to fix.

I will update the current pull request over the week-end.
