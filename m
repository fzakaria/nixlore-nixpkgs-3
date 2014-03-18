From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for running nixos tests in containers, instead of VM
Date: Tue, 18 Mar 2014 14:19:18 +0000
Message-ID: <1916.c37937421@nixpkgs.nixlore.dev>
In-Reply-To: <1916@nixpkgs.nixlore.dev>
References: <1916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1916#issuecomment-37937421
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the other thing is that many tests are less meaningful if they run on the host kernel.

However, it probably wouldn't be hard to hack something to run a test script in a container outside of a Nix build, similar to how you can run them in QEMU interactively.
