From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: explicitly give runtime dependency because clang isn't coming up as dependency
Date: Fri, 19 Feb 2016 21:15:08 +0000
Message-ID: <13135.c186410082@nixpkgs.nixlore.dev>
In-Reply-To: <13135@nixpkgs.nixlore.dev>
References: <13135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13135#issuecomment-186410082
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your code itself use clang (execute binary or open .so) you need refer directly ${clang}/bin/clang in your code (via ./configure option, or patching source at build time)

Would be better if you give link to repo to your code which not workign
