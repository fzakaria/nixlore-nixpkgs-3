From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Sat, 15 Sep 2018 21:15:49 +0000
Message-ID: <46152.c421635984@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-421635984
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, for now. `environment.pathsToLink` doesn't link `/share/X11/` from inside a store path into `/run/current-system`, therefore specifying `/run/current-system` wouldn't solve the issue for `setxkbmap` completion.

And I'm not sure if I know of all possible consequences when linking these paths as well.
