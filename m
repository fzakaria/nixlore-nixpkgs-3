From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melpaPackages: match version of magit-popup to magit
Date: Sat, 30 Dec 2017 20:02:00 +0000
Message-ID: <33191.c354565434@nixpkgs.nixlore.dev>
In-Reply-To: <33191@nixpkgs.nixlore.dev>
References: <33191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33191#issuecomment-354565434
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A word of warning: this only works as long as the user doesn't install magit-popup explicitly; if they do that, they will get the incompatible version. Actually, Emacs will try to install both versions simultaneously. That's impossible, so I'm not sure what will happen.

I've experimented with that scenario, and it appears that the older incompatible version wins out.  It effectively just negates this workaround, I think.
