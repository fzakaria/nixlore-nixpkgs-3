From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The LLVM man pages change is miserable
Date: Thu, 22 Jun 2017 06:21:31 +0000
Message-ID: <26756.c310286969@nixpkgs.nixlore.dev>
In-Reply-To: <26756@nixpkgs.nixlore.dev>
References: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756#issuecomment-310286969
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't work with `extraOutputsToInstall`, but you would be able to add `clang.cc.man` explicitly.
