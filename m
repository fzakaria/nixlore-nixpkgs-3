From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 21:14:51 +0000
Message-ID: <60176.c486429296@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-486429296
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback!
It doesn't look unmaintained, it's been getting a few commits until 4 weeks ago.
Seems that MR is the only one that mentions it's deprecated - but the replacement hasn't been merged yet.



> We may want to patch gitlab.gnome.org/GNOME/gnome-settings-daemon/blob/725d1e53fd656e1039c8da02ba0dbfd3db93b3c1/plugins/mouse/gsd-mouse-manager.c#L119, as without mousekeys being on PATH, the typing access just immediately switches itself off with the only error being logged in journal.

But isn't mousekeys on the `PATH`? Or how did you install it for use with GNOME?
