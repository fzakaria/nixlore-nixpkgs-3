From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xen: modular expression
Date: Sun, 05 Mar 2017 14:32:20 +0000
Message-ID: <23441.c284231660@nixpkgs.nixlore.dev>
In-Reply-To: <23441@nixpkgs.nixlore.dev>
References: <23441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23441#issuecomment-284231660
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in this PR, please no.

The result would be that this won't ever get applied until 4.7 works as well as 4.5 and I'll have to backport new patches to nixpkgs xen to my branch for another year.

The core of this patch got born quite awhile ago when I tried to update to newly released 4.6 and before old versions were scrubbed from nixpkgs and I backported bleeding from all the orifices four or five times since then.

Let's just merge this so that if anyone gets serious about getting 4.7 working they'll do it on a less copy-pastey and more modular foundation. I can't make 4.6 work well enough yet.

One piece at a time, please.
