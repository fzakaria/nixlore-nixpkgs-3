From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Tue, 05 Apr 2016 07:03:01 +0000
Message-ID: <14366.c205686280@nixpkgs.nixlore.dev>
In-Reply-To: <14366@nixpkgs.nixlore.dev>
References: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366#issuecomment-205686280
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libgit2 update (shared by all packages) broke the older version of libgit2-glib in gnome-3.18. I suppose we should keep these two close to each other, either both outside gnome3 or both in. I expect it should be easiest to keep them shared by all, similarly to glib itself. @lethalman: what do you think?

Otherwise I can't see any significant regressions, so we could merge and continue fixing gnome-3.20 on master.
