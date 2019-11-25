From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8: 19.1.1 -> 19.2.1
Date: Mon, 25 Nov 2019 23:25:13 +0000
Message-ID: <72331.c558387166@nixpkgs.nixlore.dev>
In-Reply-To: <72331@nixpkgs.nixlore.dev>
References: <72331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72331#issuecomment-558387166
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw it takes around 40-55 minutes to build graal8 on my gamer Lenovo Legion laptop. On my brand new MacBook, it takes even shorter, but in this PR I'm adding a patch that causes ~3 hour rebuild from scratch (gcc/llvm/clang are all recompiled), so this PR will be exceptionally long for Darwin.
