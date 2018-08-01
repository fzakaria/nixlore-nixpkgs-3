From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 01 Aug 2018 20:33:55 +0000
Message-ID: <40826.c409712870@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-409712870
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this locally for the past few months without issue; I can rebase this on staging and set the `HOME = "."` fix, but I haven't had time to try getting `texlive-2018` working properly.  Some of the core tools have changed their inter-dependencies, I think, so the split of the output packages has to proceed in a different order (maybe).  

We'd also want to mirror those tarballs to the content-addressed cache and/or IPFS and/or @veprbl's server, since I doubt math.utah.edu has a ton of bandwidth.
