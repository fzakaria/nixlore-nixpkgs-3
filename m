From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix fallout from GCC 7
Date: Sun, 18 Feb 2018 22:57:16 +0000
Message-ID: <31747.c366555928@nixpkgs.nixlore.dev>
In-Reply-To: <31747@nixpkgs.nixlore.dev>
References: <31747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31747#issuecomment-366555928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more fixes have landed, and last parts of the [tested job](https://hydra.nixos.org/build/69571676) are finishing now.  [Hydra regression](https://github.com/NixOS/nixpkgs/pull/35125) is notable IMHO, but on the whole:  **last call** before merging to master!

Hydra shows under two hundred build-time regressions for x86_64-linux, roughly the same set for aarch64-linux and almost none for x86_64-darwin.  That seems reasonable to me; the rest should be possible to handle directly on master, for packages with enough interest.
