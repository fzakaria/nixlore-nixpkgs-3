From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs fails to build on master
Date: Mon, 18 May 2015 09:55:31 +0000
Message-ID: <7881.c103000866@nixpkgs.nixlore.dev>
In-Reply-To: <7881@nixpkgs.nixlore.dev>
References: <7881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7881#issuecomment-103000866
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman, I think we should drop https://github.com/NixOS/nixpkgs/commit/13e48c8cc9ff9f8bd894cbebc015872071cc6c66 again. The jailbreak doesn't achieve anything: the build still fails. The only difference is that now it compiles for 30 minutes before failing instead of failing immediately, which is not an improvement, IMHO.
