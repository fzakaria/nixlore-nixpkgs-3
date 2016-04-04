From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timerecurrence not building
Date: Mon, 04 Apr 2016 10:06:45 +0000
Message-ID: <11582.c205226455@nixpkgs.nixlore.dev>
In-Reply-To: <11582@nixpkgs.nixlore.dev>
References: <11582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11582#issuecomment-205226455
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charles-cooper, these build errors are a bug in the package that should be reported upstream and fixed upstream. We configure (almost) all of our Haskell builds with `--enable-tests`, and IMHO it's quite reasonable to expect that test code shipped as part of the distribution succeeds.

Cc: @hellertime, who maintains `time-recurrence`.
