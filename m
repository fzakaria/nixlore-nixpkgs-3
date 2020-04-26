From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Sun, 26 Apr 2020 18:45:31 +0000
Message-ID: <85950.c619603984@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-619603984
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some discussion points:

1. Not sure how to commit this while acknowledging your changes. Is mentioning you in the commit ok or how is this typically done? If I squash I'm the only author, afaik.
2. Should the clang_9 and llvm_9 variables be defined in the `top-level/all-packages.nix` file or is it ok as-is? The advantage of doing it in the top-level could be that someone can override them once clang-10 and llvm-10 are out of RC phase, I think. At least, that's what I think the top-level file does.
