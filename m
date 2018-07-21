From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 21 Jul 2018 21:26:33 +0000
Message-ID: <41340.c406824487@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406824487
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed https://github.com/dezgeg/nixpkgs/commit/f3758258b8895508475caf83e92bfb236a27ceb9 to staging with a hope that it resolves this issue. We'll see how it goes in the next days once hydra rebuilds the world.
