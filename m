From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Tue, 13 Feb 2018 18:15:35 +0000
Message-ID: <33374.c365355267@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#issuecomment-365355267
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qt4 build seems broken on Darwin (noticed accidentally).

I believe that's due to the same problem clang-5 had with qt5 (update: [yep here's the qt5 job, compare the two log tails](https://hydra.nixos.org/build/68599039)-- can whatever fixed qt5 be also done for qt4?
