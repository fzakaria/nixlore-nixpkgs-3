From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 10 Feb 2020 21:28:36 +0000
Message-ID: <75389.c584365624@nixpkgs.nixlore.dev>
In-Reply-To: <75389@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#issuecomment-584365624
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar

> tests

Done. No idea if it works, though.

@rnhmjoj

> Also, is the problem in #4300 still present?

Hm, I use it pretty much the same way as the author there, but I see no such thing here. I'll check carefully later.

@misuzu @bb2020

> slimlock

Should be fixed now.

> Also xserver.displayManager.setupCommands was not available in the previous version. Maybe we can find a way to implement it now.

Yes, we can implement it now. Will do later.

@FRidh

> Regarding compatibility, is it possible to add a check preventing it from being used with incompatible DE's?

Sure, but I don't know which ones are incompatible, I only use xmonad.

> Release notes should not be undone

Well, what should I do then? That release note is no longer valid. Should I add another one there saying that it was re-added again or what?

@ ALL

Also renamed the attribute to `slim-ng` and added an alias on popular demand.
