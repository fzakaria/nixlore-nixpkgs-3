From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libs: make splitString also split last separator
Date: Sun, 19 Mar 2017 20:05:52 +0000
Message-ID: <23851.c287643454@nixpkgs.nixlore.dev>
In-Reply-To: <23851@nixpkgs.nixlore.dev>
References: <23851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23851#issuecomment-287643454
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we merge such a horrible implementation? (The first version was horrible too, of course, but this would have been a good occasion to fix it.)

Compare with how Haskell does it (which is better): http://hackage.haskell.org/package/split-0.1.2.3/docs/src/Data-List-Split-Internals.html#splitOn
