From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 22:01:43 +0000
Message-ID: <35355.c367837338@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367837338
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is any of the above aggressive?

Jan,

Let me start with recognizing that you don't care for PulseAudio and
possibly the entire FreeDesktop software universe. You have made your
opinion of Poettering quite clear. I appreciate your position on
this, and respect your choice.

As an organizational goal, the NixOS system defaults should do a nice
job representing a common, well supported base system to work off of.
It is especially nice when this default also matches what most users
are already using, and what upstream software writers are expecting.

In the case of Firefox, indeed -- upstream expects PulseAudio and
we're inclined to follow that lead. NixOS does not have the user base
or contributor base to put up a meaningful resistance to far-reaching
ecosystem changes like this.

In the case of users, because NixOS has no sort of metrics collection
mechanism, it is much harder to tell. However, anecdotally, it is
a very common option to enable -- present in most public
configurations and tutorials I've come across.

It seems to be a very common opinion that NixOS should in fact enable
PulseAudio if sound is enabled by default, and indeed I also support
that position. 

However, my position on PulseAudio is not what I'm writing this for,
it is more about your approach to communicating about the issue. Your
behavior on these recent pull requests have distressed, upset, and
frustrated fellow members of the community.

Firstly: it is not appropriate to compare a configuration setting
about sound to the Stasi, or a re-framing of a poem about the
systematic extermination of people.

Secondly: a much easier way to explain the PRs around enabling
PulseAudio is that it is considered an improvement to the defaults.
Not an attack upon you, not conspiracy against you.

People have different opinions from you, and that is okay. This is a
beautiful part of the NixOS configuration mechanism!

When people do things you disagree with, it is not stupid. When people
do things you disagree with, it is not crazy. It is not appropriate to
question a fellow contributor's mental fitness because you don't care
for the work they've done.

Franz is not lying when he interprets his experience and observations
and concludes that most NixOS users are using PulseAudio. It is not
appropriate to accuse well-meaning core contributors of lying.

Finally, nobody is forcing you to use any software. You can choose to
not use NixOS. In a lot of ways, you already have -- by making SLNOS.
NixOS has no intentions of making SLNOS hard to maintain, and at the
same time NixOS is not beholden to making it easy or convenient for
SLNOS to exist.

If you truly believe NixOS contributors are crazy, lying, and
conspiring against you, then I wholeheartedly recommend you avoid
such a toxic environment. Otherwise, please tone down your rhetoric
and cease with the personal attacks. 
 
Thank you,
Graham
