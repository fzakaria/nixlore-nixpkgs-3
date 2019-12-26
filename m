From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manual-combined fails to build after awstats update
Date: Thu, 26 Dec 2019 12:53:44 +0000
Message-ID: <76493.c569053694@nixpkgs.nixlore.dev>
In-Reply-To: <76493@nixpkgs.nixlore.dev>
References: <76493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76493#issuecomment-569053694
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst this was my mistake :disappointed: I had added the entry to the manual. Unfortunately I confused myself by checking the manual on another PR, and then thinking I had checked the manual for the `awstats` PR. The issue was compounded by me being rather occupied on Christmas day (mostly with only cell phone but no computer), which I supposed in hindsight was a reason I shouldn't have merged the change on Christmas eve after the kids were in bed. I apologize for all the hassle.

It looks like the `extraConfig` option lost its `description` during this PR... another thing I would have noticed if I had checked the manual... When @aristaeus is back they can create a PR to add a description along the lines of `Extra configuration to be appendend to awstats.''${name}.conf.`, unless this pressing enough you want me to file a PR today.

Thanks again to all who helped out on this!
