From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.terminal: 0.6.3 -> 0.8.5.1
Date: Wed, 21 Jun 2017 14:36:34 +0000
Message-ID: <26742.c310098766@nixpkgs.nixlore.dev>
In-Reply-To: <26742@nixpkgs.nixlore.dev>
References: <26742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26742#issuecomment-310098766
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really weight in on the "by design or not" from the perspective of NixOs; other than the fact that the fact that most packages are stuck on a pre-`gnome3` version might as well be explained by laziness (not to be understood as a language feature but rather a feature of humanity) as by being a design decision proper.

I did do a bit of research on whether there are any Xfce-given reasons to hold back to the GTK+2 versions, but I can't really find any such indication on their site. As a matter of fact I couldn't find any support schedules on the Xfce site, which leads me to understand their policy as "just push forward and let the distributions deal with the rest" - but I might be wrong.

The first version of Xfce that contained GTK+3 components was Xfce 4.12, released on February 28, 2015. Also there's [this discussion](https://blog.alteroot.org/articles/2017-05-30/road-to-xfce-4.14-part-2.html)  on moving forward to Xfce 4.14, which talks of a full transition to GTK+3.

And then there's "what is everyone else doing"; at least Ubuntu, Fedora & Arch are pushing forward to the new Xfce libraries. Millions of users can't be wrong :stuck_out_tongue:
