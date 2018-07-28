From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sat, 28 Jul 2018 08:31:36 +0000
Message-ID: <44137.c408592305@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408592305
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks fine and grv works as expected.

The bumped deps don't seem to cause an outbreak of breakage.

@dtzWill one minor nitpick is that `grv` should be reffered to as `gitAndTools.grv` in the commit messages.


I've built the affected packages locally. They look ok. Lets see what ofBorg says before I merge this just to be sure (about aarch64 and darwin…)
@GrahamcOfBorg build julia_05 gitAndTools.grv blsd (I expect julia to time out...)
