From: "rqcy" <rqcy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnuplot: mistting lua/tikz terminal
Date: Fri, 22 Dec 2017 22:20:52 +0000
Message-ID: <32941.c353683655@nixpkgs.nixlore.dev>
In-Reply-To: <32941@nixpkgs.nixlore.dev>
References: <32941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32941#issuecomment-353683655
X-GitHub-Login: rqcy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rqcy -- if you have a moment, would you try the fix in #32957 or otherwise comment on whether this works for your workflow/use case?
>
> I've never used gnuplot's tikz terminal before so made a few guesses as to how one generally does things O:).

Thanks for talking care of this issue.

With NixOS I really have little experience and things are still very
difficult, so I don't think that I can contribute directly.

I could add that the gnuplot style files can be generated with a lua
script:

lua $GNUPLOT_DIR/lua/gnuplot-tikz.lua style

(I made up GNUPLOT_DIR)

Hope that's at least a little helpful.

Thanks again!
