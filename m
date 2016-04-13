From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 08:23:51 +0000
Message-ID: <14634.c209300082@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209300082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunately often the case when changing test runner.

What I don't like is that the behaviour is different with Nix than on
NixOS. Did you enable Nix Chroot. If not, please do so and try again
without pytest.
On Apr 13, 2016 10:16 AM, "berdario" notifications@github.com wrote:

> Indeed, it seems that the error disappears, but there are even more
> failures in other parts of the test suite:
> 
> https://gist.github.com/anonymous/7c7c58620b7b96aca8e4f7dfcd73c37f
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209296839
