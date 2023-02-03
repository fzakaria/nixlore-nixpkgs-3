From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Don't depend `curl-config` when cross-compiling.
Date: Fri, 03 Feb 2023 16:37:03 +0000
Message-ID: <61552.c1416115891@nixpkgs.nixlore.dev>
In-Reply-To: <61552@nixpkgs.nixlore.dev>
References: <61552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61552#issuecomment-1416115891
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic.git almost builds but fails at `t2082-parallel-checkout-attributes.sh` so closing this
