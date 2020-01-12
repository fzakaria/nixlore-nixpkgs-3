From: "frio" <frio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Various evil-related packages broken since the last ELPA bump
Date: Sun, 12 Jan 2020 21:54:00 +0000
Message-ID: <77455.c573461535@nixpkgs.nixlore.dev>
In-Reply-To: <77455@nixpkgs.nixlore.dev>
References: <77455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77455#issuecomment-573461535
X-GitHub-Login: frio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone unfamiliar with emacs development, it's hard to tell what's happening upstream with undo-tree, but it appears this was a bug and has (maybe?) been fixed in 0.7.1 or 0.7.2 (the changelogs just says "bug fix release", see https://elpa.gnu.org/packages/undo-tree.html and http://git.savannah.gnu.org/gitweb/?p=emacs/elpa.git;a=commitdiff;h=0ba3bb020fee321eb66ee45a8997427e00353487).

Hopefully an ELPA bump should resolve.
