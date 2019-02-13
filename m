From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Remove indeterminism in manpages
Date: Wed, 13 Feb 2019 21:41:45 +0000
Message-ID: <55729.c463384964@nixpkgs.nixlore.dev>
In-Reply-To: <55729@nixpkgs.nixlore.dev>
References: <55729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55729#issuecomment-463384964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I wonder whether to put a meaningful date in there instead.  Example if we run `date -r .` soon after unpacking, it will get us stamp stored on the root dir in the tarball `Tue Nov  4 08:39:21 UTC 2014` &ndash; that's fairly easy and probably quite accurate.  What do you think?

EDIT: well, perhaps the stamp of `ChangeLog` file or the first line from it would be a better pick, but that's details...
