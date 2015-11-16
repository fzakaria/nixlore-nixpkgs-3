From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #7272 - Allow users to override importsArgs in eval-config.nix.
Date: Mon, 16 Nov 2015 13:45:41 +0000
Message-ID: <8932.c157030376@nixpkgs.nixlore.dev>
In-Reply-To: <8932@nixpkgs.nixlore.dev>
References: <8932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8932#issuecomment-157030376
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman ,
Right, this only solve a problem which is that we can set default values from out-side NixOS, so the current patch does not solve the issue, and I originaly thought that the issue was related to the modulePaths, which as it got reverted made me accidentally thought that this was fixed, but this is not.

I suggested an alternative in https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-157028786 which I think might work for your use case, if you were to separate the module arguments from the paths arguments.

@domenkozar Thanks for pinging.
