From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdovi: 3.3.1 -> 3.4.0
Date: Wed, 16 Dec 2026 11:39:47 +0000
Message-ID: <599630.c7769318640@nixpkgs.nixlore.dev>
In-Reply-To: <599630@nixpkgs.nixlore.dev>
References: <599630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599630#issuecomment-7769318640
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216113947.piYTsk1vZPLjpf4OKC5J1H6s-H9jNwfksIPaiPEcXwU@z>

Investigating these failures a bit.

These are unrelated to the update:
 - `chiaki-ng` fail fixed by #478119
 - `kphotoalbum` failing on master: https://hydra.nixos.org/build/357668304

I couldn't find much on the other two. I cherry-picked this commit onto the latest `master` and both built fine.

If rebased to the latest `master`, I think `nixpkgs-review` will show no fails.
