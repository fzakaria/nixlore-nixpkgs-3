From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: obey NIX_BUILD_CORES for make invocation
Date: Fri, 22 Apr 2016 06:45:56 +0000
Message-ID: <14887.c213289570@nixpkgs.nixlore.dev>
In-Reply-To: <14887@nixpkgs.nixlore.dev>
References: <14887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14887#issuecomment-213289570
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running: nix-build --option build-use-chroot true --option build-cores 2 ... against a patched release/16.03 . should be done... tomorrow.
