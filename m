From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 15:42:14 +0000
Message-ID: <45364.c414363646@nixpkgs.nixlore.dev>
In-Reply-To: <45364@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#issuecomment-414363646
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those provide different pkg-config files for openblas, see https://github.com/NixOS/nixpkgs/pull/45257. If you want to switch to blas completely, you probably would have to provide equivalents of those for blas. For now I'd just try to add blas *in addition* to openblas. Its not pretty but it might work (its only needed to compile the cython files interfacing with linbox).
