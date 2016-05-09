From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox has no icon in KDE 5 since multiple-outputs merge
Date: Mon, 09 May 2016 15:09:28 +0000
Message-ID: <15171.c217892490@nixpkgs.nixlore.dev>
In-Reply-To: <15171@nixpkgs.nixlore.dev>
References: <15171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15171#issuecomment-217892490
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe using makeQtWrapper would fix something? I'm completely making a guess here, though.

That's a good idea, but it doesn't seem to help. Still, I updated the dropbox expression in master because it _should_ be using `makeQtWrapper`.

Now I'm wondering if the problem is actually with KDE 5's system tray.
