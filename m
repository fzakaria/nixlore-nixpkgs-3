From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graalvm: rc15->19.0.0
Date: Wed, 15 May 2019 00:24:29 +0000
Message-ID: <61475.c492458073@nixpkgs.nixlore.dev>
In-Reply-To: <61475@nixpkgs.nixlore.dev>
References: <61475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61475#issuecomment-492458073
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What errors are you getting, I tested your commit directly with (my nix is sandboxed) `NIX_PATH=nixpkgs=$PWD:nixpkgs-overlays=/ nix-build . -A graalvm8 --verbose` and then I garbage collected all my generations, and downloaded all the hashes anew.It's not finished running, but I'm further in than all the bugs that I was fighting with.
