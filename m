From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sun, 16 Dec 2018 15:07:30 +0000
Message-ID: <52255.c447650216@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447650216
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg seems to be unhappy with me:

* https://gist.github.com/GrahamcOfBorg/84a2d291d9d35fa5ab6a32ee70bf1cb2
  ```
  cannot find attribute `haskell.compiler.dwarf.ghc844'
  ```
  no idea why
* ARM build https://github.com/NixOS/nixpkgs/pull/52255/checks?check_run_id=41635996
  * `No space left on device`
* x86_64-linux https://github.com/NixOS/nixpkgs/pull/52255/checks?check_run_id=41642828:
  * `timed out after 1800 seconds`
