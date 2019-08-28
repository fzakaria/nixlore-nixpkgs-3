From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.mps: init at 2019.2
Date: Wed, 28 Aug 2019 09:36:30 +0000
Message-ID: <66824.c525665106@nixpkgs.nixlore.dev>
In-Reply-To: <66824@nixpkgs.nixlore.dev>
References: <66824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66824#issuecomment-525665106
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping other JetBrains co-maintainers @edwtjo @Mic92 @loskutov @miltador.
Could you please review the PR?

The package works fine for me on NixOS with sandboxing. The part I am not sure about is the download link: it is different from other product and includes major version twice (e.g., for `2019.1.5` it is `https://download.jetbrains.com/mps/2019.1/MPS-2019.1.5.tar.gz`). I think this should work fine with the package updated, but I'll need to bump the major version manually once in a while.
