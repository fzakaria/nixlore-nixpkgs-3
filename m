From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: compile with DWARF support by default
Date: Wed, 18 Sep 2019 15:49:55 +0000
Message-ID: <68362.c532747242@nixpkgs.nixlore.dev>
In-Reply-To: <68362@nixpkgs.nixlore.dev>
References: <68362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68362#issuecomment-532747242
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke ghc`s ability to link executables. The compiler is pretty much unusable in that state: https://github.com/NixOS/nixpkgs/issues/69023. Furthermore, it broke the compiler on Windows: 2021578686790d2c733eb1fa9c2034826996b176.
