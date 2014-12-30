From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] Switch default version of GNU Make to 4.x
Date: Tue, 30 Dec 2014 14:50:49 +0000
Message-ID: <4943.c68362029@nixpkgs.nixlore.dev>
In-Reply-To: <4943@nixpkgs.nixlore.dev>
References: <4943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4943#issuecomment-68362029
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't know we had pretty printing. I'd be interested in the new flag:

> New command line option: --output-sync (-O) enables grouping of output by
> target or by recursive make.  This is useful during parallel builds to avoid
> mixing output from different jobs together giving hard-to-understand
> results.

Also I think that some performance regressions from 3.82 are fixed in both 4.0 and 4.1.
