From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Wed, 27 Feb 2019 03:36:43 +0000
Message-ID: <55933.c467711114@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-467711114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo I don't see a problem with that. You are the upstream, so we probably get the best version of pygmentex here. The way we package texlive, from snapshots of a rolling release, there isn't really much guarantee about versions of things in the first place, I think. But we could, of course, change `pygmentex.src` to use it's value from `texlive`.
