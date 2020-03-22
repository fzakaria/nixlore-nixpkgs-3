From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zathura: 0.4.4 -> 0.4.5 and plugins update
Date: Sun, 22 Mar 2020 08:22:10 +0000
Message-ID: <81124.c602163926@nixpkgs.nixlore.dev>
In-Reply-To: <81124@nixpkgs.nixlore.dev>
References: <81124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81124#issuecomment-602163926
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why?
> 
> Well, in the past they had some issues with their GitLab instance. Now they don't, and it seems like a more official source to me, compared to that GitHub mirror. If you strongly think I should revert it, I'll do it.

I was mostly wondering about the tarballs downloaded with fetchurl like
https://pwmt.org/projects/zathura/plugins/download/${name}.tar.xz
Each plugin has a page with tarball hashes (e.g. [1]). Those should be more stable than GitLab tarballs.

[1] https://pwmt.org/projects/zathura-pdf-poppler/download/
