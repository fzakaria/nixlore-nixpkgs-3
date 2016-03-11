From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: Update, add Mac support, drop old versions.
Date: Fri, 11 Mar 2016 19:11:35 +0000
Message-ID: <10976.c195503295@nixpkgs.nixlore.dev>
In-Reply-To: <10976@nixpkgs.nixlore.dev>
References: <10976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10976#issuecomment-195503295
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a clang-based toolchain (build on top of that one, i.e. still using gcc-built newlib), if anyone is interested (see its nix-expr in the same folder). I think the C++ stdlib isn't set up with it though (I don't need it myself).
