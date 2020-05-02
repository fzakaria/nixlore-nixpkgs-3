From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Sat, 02 May 2020 21:36:34 +0000
Message-ID: <85950.c623016440@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-623016440
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed new changes with the source changes. I've removed the symlinks from afl-clang to afl-clang-fast. I've applied the getenv("AFL_PATH") patch as well.
