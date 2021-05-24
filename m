From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package darling
Date: Mon, 24 May 2021 15:57:26 +0000
Message-ID: <38628.c847145246@nixpkgs.nixlore.dev>
In-Reply-To: <38628@nixpkgs.nixlore.dev>
References: <38628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38628#issuecomment-847145246
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have this part: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/darling-dmg/default.nix

darling-dmg is just part of [darling](https://github.com/darlinghq/darling). To be exact, it is included as a submodule in the source tree of darling.

The darling build will come with kernel modules. It would need someone with kernel-packaging experience to pack it into Nixpkgs.

Build instructions in the Darling Docs:

https://docs.darlinghq.org/build-instructions.html
