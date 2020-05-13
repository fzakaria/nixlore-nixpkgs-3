From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 22:20:55 +0000
Message-ID: <87546.c628275929@nixpkgs.nixlore.dev>
In-Reply-To: <87546@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#issuecomment-628275929
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c: AVX seems to have been introduced in Intel CPUs with Sandy Bridge in 2011, and then later by AMD the same year. I suspect all current (and recent) laptops support AVX just fine...

I see some contradictory reports, including reports like that https://www.eurogamer.net/articles/digitalfoundry-2017-intel-pentium-g4560-budget-cpu-king-review_1 where people (who allegedely benchmarked the physical CPU in question) say that a new Intel Pentium CPU in the end of 2017 lacked AVX2, while not saying anything about AVX…
