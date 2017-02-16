From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 16 Feb 2017 09:56:38 +0000
Message-ID: <16654.c280285716@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-280285716
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Oh, that's not what I meant! (Sorry for bad wording.) I mean that many committers to the main repo is both a blessing and a curse. (I think a hierarchical approach, like the topic specific sub-trees of Linux development is a better model. AFAIK, only Linus has commit access to the main repo.)

I think hierarchical model is nice, it also needs more contributors than
we have now — I have recently checked one of the Linux releases, and the
number of people directly sending changes to Linus Torvalds is larger 
than the number of committers in NixPkgs. The total number of
contributors to a single Linux kernel release is higher than the total
number of contributors across NixPkgs history.

When some area does have multiple people who can be reasonably declared
maintainers, I am all for encouraging the maintainers to set the rules.

For most packages I maintain I support people committing improvements
if they use the package, tested the improvements and do not know any
negatives.

>You mean where to push updates that will cause some regressions that negatively affect _some_, however few, people?

You mean known bad effects. In that case we usually provide multiple
options in Nixpkgs until nobody admits using them.

I ask about running Maxima on fresh SBCL without waiting for Hydra to
check that ACL2 didn't get broken by the update. Also, how do we update
libxml2 without drowning in merge conflicts.
