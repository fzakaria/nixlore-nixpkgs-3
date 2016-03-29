From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux nixos module: add nixos program module for tmux
Date: Tue, 29 Mar 2016 13:46:33 +0000
Message-ID: <14175.c202900219@nixpkgs.nixlore.dev>
In-Reply-To: <14175@nixpkgs.nixlore.dev>
References: <14175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14175#issuecomment-202900219
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New modules/packages won't be added to release branches by default, but if you open a PR or issue about it, chances are it will be accepted, if it doesn't affect existing modules/packages.

As for the state of this PR, it looks OK to me. I hesitate to merge only because it's so trivial that one might argue that it's better for people to just set `environment.etc."tmux.conf".text` themselves. Now, I realize there's a precedent for these kinds of modules (I even submitted one myself), but I wonder if we should limit their proliferation.
