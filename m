From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: reproducible by default?
Date: Wed, 16 Dec 2026 09:52:04 +0000
Message-ID: <106643.c7766420593@nixpkgs.nixlore.dev>
In-Reply-To: <106643@nixpkgs.nixlore.dev>
References: <106643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106643#issuecomment-7766420593
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically I lost interest ;)

I filed the issue as a question: it this something we want? The fact that it has been open for 6 years kinda suggests 'not really'.

To be clear I still find binary reproducibility incredibly important. However, it seems there's not a lot of interest in tweaking gnutar's default behavior, which is in line with the fact that 'deviating from upstream' is somewhat frowned upon in nixpkgs generally. So perhaps the right way forward is fixing instances where gnutar is used and needs to be reproducible on a case-by-case basis instead of trying to do it nixpkgs-wide - that might also e.g. more easily allow choosing 'meaningful' timestamps rather than just stripping them. For the general case it seems it's less clear-cut what the implementation should look like than I originally thought.

(to be honest I've felt this way for quite a while now, but since there was some activity I left it open for others to coordinate. I guess I was in the xmas cleaning spirit yesterday :) )
