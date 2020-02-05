From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Wed, 05 Feb 2020 11:17:11 +0000
Message-ID: <78482.c582360812@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-582360812
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif I think it would be usefull to not build manpages per default like for llvm and add a version with manpages. This is how it is done for clang/llvm to reduce dependencies (see #26756). The manpage-dependencies should also be optional.
I will take a closer look later.
