From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: allow dependencies for python scripts
Date: Mon, 18 Feb 2019 13:29:54 +0000
Message-ID: <55933.c464731849@nixpkgs.nixlore.dev>
In-Reply-To: <55933@nixpkgs.nixlore.dev>
References: <55933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55933#issuecomment-464731849
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo I guess those can be also provided by your expression if it mimics a texlive package (see #17748). Ideally, that custom expression should then be injected back into `texlive`, though, AFAIK, there is no mechanism for doing that at the moment.
