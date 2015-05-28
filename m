From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 20:40:36 +0000
Message-ID: <8042.c106589507@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106589507
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I could easily change to a two-file solution, but I just don't see the benefit to it. What's the argument for having two almost identical files, beyond the fact that almost no other package does it (which sounds mostly like argumentum ad populum)? DRY is one of the more important tenets of software engineering after all...
