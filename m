From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man pages no longer available
Date: Thu, 12 May 2016 01:21:51 +0000
Message-ID: <15392.c218635434@nixpkgs.nixlore.dev>
In-Reply-To: <15392@nixpkgs.nixlore.dev>
References: <15392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15392#issuecomment-218635434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well, sections 2 and 3 are in a separate output. In any case, you should get them if you add `manpages.docdev`.

Perhaps we could have a top-level alias for these, e.g. `man-pages-c`. I split them, as those sections seem not needed by most man-page users, and they took the vast majority of space &ndash; `du` reports 8.5 MiB docdev and 1.4 MiB out.
