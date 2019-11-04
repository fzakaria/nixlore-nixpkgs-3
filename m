From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2018 -> 2019, poppler: 0.74.0 -> 0.81.0
Date: Mon, 04 Nov 2019 17:34:07 +0000
Message-ID: <71419.c549463669@nixpkgs.nixlore.dev>
In-Reply-To: <71419@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419#issuecomment-549463669
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had trouble connecting to mirror address over the past 24 hours or so-- is the host still okay?

I was messing with the server configuration last night, this is now fixed. Thanks.

> Is there a not-the-worst way to share your snapshot such that one or more of us could try mirroring as well?

I tried adding IPFS for texlive-2017, but AFAIK nobody joined that. I'm open to proposals, though.

> Ah right sorry. I am a bit surprised that LibreOffice fails, though…

@7c6f434c It failed on my machine during the test with IO exception while trying to write to the $TEMP. It builds just fine on NixOS with sandboxing.
