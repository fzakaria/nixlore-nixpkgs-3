From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu-config package reports wrong location for --incpkgdatafile
Date: Tue, 15 Oct 2019 03:39:25 +0000
Message-ID: <71142.c542022056@nixpkgs.nixlore.dev>
In-Reply-To: <71142@nixpkgs.nixlore.dev>
References: <71142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71142#issuecomment-542022056
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the magic of NixOS I created my own icu package that didn't do the split at all so I could at least get my application compiled.

If the split is actually needed, fixing that is over my pay-grade.

I tried, but I just made it worse.
