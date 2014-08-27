From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Don't use --tmpdir for mktemp
Date: Wed, 27 Aug 2014 09:00:34 +0000
Message-ID: <3806.c53543434@nixpkgs.nixlore.dev>
In-Reply-To: <3806@nixpkgs.nixlore.dev>
References: <3806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3806#issuecomment-53543434
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already have a commit ready for _all_ `nix-prefetch-*` utils, but I'd prefer to either use `-t`, inline `${TMPDIR:-/tmp}` or the non-deprecated `-p ''`, just need someone to confirm whether it's working on OS X.
