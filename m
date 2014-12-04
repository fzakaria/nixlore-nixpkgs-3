From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Thu, 04 Dec 2014 16:53:10 +0000
Message-ID: <5194.c65663239@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65663239
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think that the subpixel filter effect also depends on the particular screen (e.g. changing "contrast" on my monitor destroys the rendering), so I quite liked that ClearType wizard I once ran in Win XP -- several times you choose your best from several renderings, and it converges to a setting that you like. (Creating such a tool is perhaps too far from reality ATM.)

I don't think it would be too hard to make some kind of A/B testing tool to generate Fontconfig configurations and display them in side-by-side windows of some font previewing program by setting `FONTCONFIG_FILE`. But that's not the problem we need to solve here, just another yak for the pen :-)
