From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.3 -> 2.4
Date: Tue, 19 Feb 2019 22:22:46 +0000
Message-ID: <56028.c465335411@nixpkgs.nixlore.dev>
In-Reply-To: <56028@nixpkgs.nixlore.dev>
References: <56028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56028#issuecomment-465335411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the CLang build on Linux (`nix-build -E "with import ./. {}; wrapWeechat (weechat-unwrapped.override { stdenv = pkgs.clangStdenv; }) {}"`) passes for me, so I'm afraid that this a darwin-only problem.
