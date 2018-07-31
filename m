From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Tue, 31 Jul 2018 08:06:39 +0000
Message-ID: <44217.c409133550@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409133550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm never quite sure when GitHub sends notifications, either. Did it tell you that I pushed my changes so far when you asked for them an hour ago, or should I have written a comment saying so...?

Simple build fixes are unaffected by the freezes: https://wiki.gnome.org/ReleasePlanning/Freezes

> The patches in this branch are now exactly the patches that are on master upstream, which I hope will make them easy to evaluate when upgrading.

I would use `fetchpatch` then.

> I'm never quite sure when GitHub sends notifications, either. Did it tell you that I pushed my changes so far when you asked for them an hour ago, or should I have written a comment saying so...?

I am not sure either, this time I received a notification but sometimes I do not. The difference seems to be that other projects use `appstream-util validate` command, whereas Builder uses `appstream-util validate-relaxng`. Ignoring it for now is probably the best choice of action.
