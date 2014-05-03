From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Handbrake 0.9.9 and break out its patches
Date: Sat, 03 May 2014 22:27:43 +0000
Message-ID: <2482.c42118147@nixpkgs.nixlore.dev>
In-Reply-To: <2482@nixpkgs.nixlore.dev>
References: <2482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2482#issuecomment-42118147
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, will do that :-) in any case you're right from a maintenance
standpoint, it'll be more work to maintain handbrake this way.

OTOH several of the packages used are abandoned upstream and the patches
are good, and the libdvd\* and ffmpeg packages are updated beyond what
handbrake has.

I guess the correct solution is to get the handbrake guys to make local
building optional, and this PR is instead just using the same strategy
they're using :)
On May 3, 2014 10:47 PM, "Bjørn Forsman" notifications@github.com wrote:

> @wmertens https://github.com/wmertens: No, please don't do that. I
> meant multiple commits within the same PR.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2482#issuecomment-42116012
> .
