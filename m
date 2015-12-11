From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 19:56:46 +0000
Message-ID: <11557.c164034143@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164034143
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka, if the problem is "how to allow https://github.com/NixOS/nixpkgs/pull/11535 and other changes from Google Employees", then the solution is just amend COPYING to have "Copyright (c) 2003-2015 The NixOS and nixpkgs authors" or "Copyright (c) 2003-2015 Eelco Dolstra and the NixOS and nixpkgs authors".  We don't actually need the AUTHORS file to solve this particular problem.
