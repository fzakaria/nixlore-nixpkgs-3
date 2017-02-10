From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Fri, 10 Feb 2017 14:53:12 +0000
Message-ID: <22599.c278963862@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-278963862
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have already tried a wiki

So have dozens of other projects that seem to get it working just fine. My main concern is for optics and practicality. 

1. Optics: people from all over know what a wiki is. Pages from our "wiki" are often the first result on every google search about Nix. I've known at least one person get seriously turned off when seeing a wiki with a big banner across the top that tells you not to use it, when it seems to contain (to a newcomer at least) valuable information. It frustrates project members because we can't fix bad information in there. Limiting it to a GitHub wiki or to PRs against a cookbook basically limits our documentation base to people who are comfortable contributing to open source projects, and makes the activation energy for "I just figured out how to do a thing on Nix[OS], let me tell other people" much higher. I'm not saying it should be world-editable, but the hundreds of successful wikis out there should demonstrate that there are ways to keep a running traditional wiki that doesn't get overrun by spam.

2. On practicality of the cookbook PR system: we already struggle to get code reviewed, and the project is always short-staffed. Do we really want to introduce yet another review burden for contributions? I get that misleading documentation is bad, but there are pros and cons to both sides.

Anyway, I just think that "we tried a wiki, got overrun by spam, so wikis aren't for us" is flawed reasoning. If we want GitHub sources of identity, we can OAuth against GitHub; furthermore, we can spread out the burden of spam cleanup on the mediawiki, because it's not right that @edolstra has to deal with all of it. But let's not throw the baby out with the bathwater. There's lots of reasons people want wikis, primarily because they're pretty free-form, unstructured, and low-overhead to collaboration/sharing. Trying to impose more central control/structure on it can be a fine strategy for some kinds of documentation, but it scratches a different itch.
