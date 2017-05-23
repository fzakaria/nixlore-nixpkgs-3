From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Abiword 3.0.2
Date: Tue, 23 May 2017 11:03:28 +0000
Message-ID: <26015.c303364721@nixpkgs.nixlore.dev>
In-Reply-To: <26015@nixpkgs.nixlore.dev>
References: <26015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26015#issuecomment-303364721
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't something like `NIX_CFLAGS_COMPILE = "-std=c++11"` also work? If they're using `nullptr`, then we should be compiling in C++11 mode...
