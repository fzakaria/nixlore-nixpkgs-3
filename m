From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent changes in gettext break git (at least git-rebase)
Date: Sat, 20 Feb 2016 13:47:27 +0000
Message-ID: <13150.c186601624@nixpkgs.nixlore.dev>
In-Reply-To: <13150@nixpkgs.nixlore.dev>
References: <13150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13150#issuecomment-186601624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit above doesn't affect the git -> gettext.sh link; it affects gettext.sh -> (n)gettext.
