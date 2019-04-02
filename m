From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Tue, 02 Apr 2019 19:13:00 +0000
Message-ID: <57027.c479154355@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-479154355
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, hydra has some spare capacity now, so I've done a squash and rebase, and included these commits as cherry picks:
- cracklib PR
- gtk3 update from staging
- glib update from, staging-next (to avoid a merge conflict).

Does that sound reasonable? Hopefully we'll be able to ship soon :laughing: The only blocker is pango on darwin, and I guess we could simply disable docs for now?
