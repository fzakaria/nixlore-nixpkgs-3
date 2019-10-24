From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2018 -> 2019, poppler: 0.74.0 -> 0.81.0
Date: Thu, 24 Oct 2019 11:05:24 +0000
Message-ID: <71419.c545867115@nixpkgs.nixlore.dev>
In-Reply-To: <71419@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419#issuecomment-545867115
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what really held back the other update (AFAIK) was our ongoing problem regarding hosting a snapshot of CTAN and our reliance on folks to provide hosting or no updates :(.

Anyway there might be hope! Not to oversell but about a month ago this was sent to the list:

https://tug.org/pipermail/tex-live/2019-September/044086.html

I flagged it for next time I went back to texlive packaging, but I think this might allow us to do two huge improvements:

1) Don't require adhoc hosting to provide texlive to NixOS users
2) Update more frequently, largely as a consequence of (1).

Apologies if I misjudged the implications, hope this helps and starts a new chapter of NixOS texlive goodness? :grin:
