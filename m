From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CUPS system wide client side remote printing.
Date: Wed, 20 Aug 2014 16:49:48 +0000
Message-ID: <2952.c52806769@nixpkgs.nixlore.dev>
In-Reply-To: <2952@nixpkgs.nixlore.dev>
References: <2952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2952#issuecomment-52806769
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description doesn't make sense since it was originally for a client.servername option. I later decided to ditch that approach, i.e. generating the conf from a bunch of client.\* options, and just hand the client.conf to the user. CUPS1.6+ each adds additional directives to the client.conf. I'm not following what you mean with that it does not necessarily redirect to remote CUPS daemons. Anyway, I've updated the PR with a better description.
