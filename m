From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 26 Mar 2018 00:23:33 +0000
Message-ID: <37369.c376016049@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-376016049
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed my fixes to this into #35115.

Running on top of that branch with mesa (intel), ati_unfree, and nvidia (>= 340, older don't work on my hardware) drivers without problems (GL works, VA works, no errors in any logs). The only nitpick is that I would add "nixos: " prefix to commit messages that touch nixos modules and maybe sort the commits.

LGTM when combined with #35115.
