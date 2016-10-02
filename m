From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Don't set argv[0]
Date: Sun, 02 Oct 2016 04:49:08 +0000
Message-ID: <19140.c250953527@nixpkgs.nixlore.dev>
In-Reply-To: <19140@nixpkgs.nixlore.dev>
References: <19140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19140#issuecomment-250953527
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my mistake, I misread this and thought it was an arg to the factorio binary itself, for some reason. I'd still put a note there just to explain why, though, so it doesn't get removed at some point, without checking if the bug's been fixed.

Weird that it crashes when you mix managed and unmanaged mods. Probably if you fix up that .json it writes in the mods dir, it might allow the manager to work. I've not had any issues using the mod manager alone since the early releases of 0.13.

Anyway, this is fine for committing.
