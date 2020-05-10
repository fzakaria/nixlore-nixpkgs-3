From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snakemake: 5.15.0 -> 5.16.0
Date: Sun, 10 May 2020 14:09:23 +0000
Message-ID: <87496.r408748713@nixpkgs.nixlore.dev>
In-Reply-To: <87496@nixpkgs.nixlore.dev>
References: <87496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87496#pullrequestreview-408748713
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[5.16.0] - 2020-04-29
=====================
Added
-----
- Interactive jupyter notebook editing. Notebooks defined by rules can be interactively drafted and updated using snakemake --edit-notebook (see docs).

Changed
-------
- Fixed group resource usage to occupy one cluster/cloud node.
- Minor bug fixes.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
