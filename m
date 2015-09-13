From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Sun, 13 Sep 2015 20:05:33 +0000
Message-ID: <9471.c139913690@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-139913690
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if we update mesa's LLVM to 3.7, which includes https://github.com/llvm-mirror/llvm/commit/87f3799e5634fe4e615ee994eaa23128d0317c14, the problem will go away.
