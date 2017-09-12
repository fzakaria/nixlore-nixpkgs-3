From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-trollius status
Date: Tue, 12 Sep 2017 18:26:02 +0000
Message-ID: <29208.c328940639@nixpkgs.nixlore.dev>
In-Reply-To: <29208@nixpkgs.nixlore.dev>
References: <29208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29208#issuecomment-328940639
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, though I applaud your radical approach, I personally felt that with approximately 7 packages depending on trollius, a number of which are hard for me to test, getting rid of trollius entirely would incur too much breakage for too little gain.

I have therefore created a pull request that contains the upgrade to 2.1, and also restricts the set of Python versions to actually supported ones.
This will at least remove one more broken package in the run-up to the 17.09 release.

I suppose that the removal of trollius as a dependency of those 7 packages will happen gradually over time.
