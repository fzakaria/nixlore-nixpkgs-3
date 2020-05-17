From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Sun, 17 May 2020 10:49:20 +0000
Message-ID: <87903.c629777776@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-629777776
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had more of a look at `agda-pkg`. It does a lot more than I thought it did, and the json output would be very useful, though I am not sure how you would plan on generating build instructions based on the data. For example, there is no information anywhere that `ial` should be built with `make` (that needs a `patchShebangs` according to our current package) and `standard-library` needs you to run a haskell script.
