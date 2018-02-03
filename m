From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 18:54:27 +0000
Message-ID: <33069.c362844684@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362844684
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To actually try to build the lightyear package (and not just start a shell in the build env as above), I'd use `nix-build /path/to/nixpkgs --attr idrisPackages.lightyear`
