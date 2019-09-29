From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 29 Sep 2019 15:39:15 +0000
Message-ID: <61348.c536313788@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-536313788
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SRGOM There was 3 patches (and some substitutions in nix expressions):
1) In-tree 0001-Fix-clang-libcpp-regexp.patch - needed for correct clang stdlib support, i assume this is still needed.
2) Two patches from qtc team to properly compile clazy - most definitely not needed anymore, cause 4.10 should include them.

More info on linking error (console output) would help to solve problem.
