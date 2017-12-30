From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages: match version of magit-popup to magit
Date: Sat, 30 Dec 2017 14:16:25 +0000
Message-ID: <33191.c354548446@nixpkgs.nixlore.dev>
In-Reply-To: <33191@nixpkgs.nixlore.dev>
References: <33191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33191#issuecomment-354548446
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A word of warning: this only works as long as the user doesn't install `magit-popup` explicitly; if they do that, they will get the incompatible version. Actually, Emacs will try to install both versions simultaneously. That's impossible, so I'm not sure what will happen.
