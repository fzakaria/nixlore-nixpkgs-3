From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: Add a doc output for the HTML and text files
Date: Wed, 06 May 2020 10:56:24 +0000
Message-ID: <86848.c624580067@nixpkgs.nixlore.dev>
In-Reply-To: <86848@nixpkgs.nixlore.dev>
References: <86848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86848#issuecomment-624580067
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the man pages are still available right?

Yes. And to document the exact file changes:
- `$out`: Only that `share/doc/git/git-subtree.html` is now in `$doc`
- `$doc`: Now contains `share/doc/git/{,RelNotes,technical,howto}` with `.html` and `.txt` files (and one CSS file)
