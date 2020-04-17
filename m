From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.31 -> 0.34
Date: Fri, 17 Apr 2020 09:54:27 +0000
Message-ID: <85432.c615156199@nixpkgs.nixlore.dev>
In-Reply-To: <85432@nixpkgs.nixlore.dev>
References: <85432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85432#issuecomment-615156199
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream only tests with the 2 latest released versions of llvm, ref https://github.com/crystal-lang/crystal/issues/8725#issuecomment-582592330

We should probably bump llvm in this case (I know that I previously advocated just using our default version) and put a note in there. Any thoughts?
