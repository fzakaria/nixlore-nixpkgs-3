From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-update-activation-environment is broken
Date: Wed, 24 Aug 2016 12:23:34 +0000
Message-ID: <17943.c242043688@nixpkgs.nixlore.dev>
In-Reply-To: <17943@nixpkgs.nixlore.dev>
References: <17943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17943#issuecomment-242043688
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am rebuilding dbus with --enable-user-session to see if this resolves the problem.

This doesn't help, and also breaks X logins.
