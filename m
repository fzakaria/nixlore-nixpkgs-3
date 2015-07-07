From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Build popcorntime from ci until yts movie outage is fixed
Date: Tue, 07 Jul 2015 04:06:36 +0000
Message-ID: <8677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8677
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the movie tab is broken. It's fixed in the experimental branch (master)

http://status.popcorntime.io/

> - Update - Issue with the subtitles API affects Release 0.3.7-2, Experimental builds are fine
>   May 13, 22:54 EDT
>   [...]
> - Identified - The issue with the YTS API (Movies) seems to be related to a bad response for one of the movies. The movies page will continue to be intermittent until the issue is resolved.
>   May 10, 21:29 EDT
> - Investigating - YTS (Movies) is currently unavailable for Popcorn Time release 0.3.7-2, but is still working for the experimental builds. We're looking into what the issue could be and why it's only affecting release 0.3.7-2
>   May 10, 18:34 EDT

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8677
base-commit: 243b2f79cedb87749c01126114c83daa2f86487b
