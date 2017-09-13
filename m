From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Single GNOME 3 version
Date: Wed, 13 Sep 2017 21:29:38 +0000
Message-ID: <29329.c329302553@nixpkgs.nixlore.dev>
In-Reply-To: <29329@nixpkgs.nixlore.dev>
References: <29329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29329#issuecomment-329302553
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favour of this. Even with `git diff --find-copies-harder` it was pretty hard to follow what was going on when doing the update.

@jtojnar what steps do you think are required? I can think of:

1. A single rename commit (no edits other than imports).
2. Adjust ./maintainers/scripts/gnome.sh as required.
