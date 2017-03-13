From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipython not building for python 3.3, 3.4
Date: Mon, 13 Mar 2017 16:06:27 +0000
Message-ID: <23839.c286154742@nixpkgs.nixlore.dev>
In-Reply-To: <23839@nixpkgs.nixlore.dev>
References: <23839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23839#issuecomment-286154742
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. I've pushed some updates and fixes to `master` and `release-17.03`. `ipython` now builds on Python 3.4. 

On Python 3.3 the following issue remains https://github.com/HypothesisWorks/hypothesis-python/issues/477 as well as `pathlib2` that doesn't build.
