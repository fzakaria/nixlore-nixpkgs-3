From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Fri, 22 Sep 2017 18:40:57 +0000
Message-ID: <29290.c331528671@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331528671
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant launching a TYY using the keyboard shortcut, not the tty command that returns the current session.

Can you please confirm what kernel version Nix defaults to when none is specified? Someone on irc specifically told me I'd get the latest as default so I'd like to know whether adding the line you suggested would actually change anything or whether my conflict could be with the latest version (again, the one X Server works fine from is 4.9.6...I suppose I could also try specifying that in a 17.03 build).
