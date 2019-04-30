From: "anpryl" <anpryl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: dark mode css can be passed as argument
Date: Tue, 30 Apr 2019 06:07:50 +0000
Message-ID: <60375.c487830606@nixpkgs.nixlore.dev>
In-Reply-To: <60375@nixpkgs.nixlore.dev>
References: <60375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60375#issuecomment-487830606
X-GitHub-Login: anpryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Slack package has a dark mode, but current CSS for dark mode is broken for "All threads".
> > I add an optional argument to derivation for CSS url.
> > Default CSS url is an old one, so it is backward compatible.
> 
> What do you mean it's broken? Does the default url not work anymore? If it doesn't work, we don't need to be backwards compatible.

Here is an issue https://github.com/laCour/slack-night-mode/issues/218.
Personally I switched to fork. 
But I don't think that all package users wants to switch to random fork.
