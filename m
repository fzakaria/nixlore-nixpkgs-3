From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env fails in chroot if nix.useSandbox = true
Date: Tue, 08 Jan 2019 05:30:59 +0000
Message-ID: <53576.c452180606@nixpkgs.nixlore.dev>
In-Reply-To: <53576@nixpkgs.nixlore.dev>
References: <53576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53576#issuecomment-452180606
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a Linux issue. Nested chroot do not work. So you shouldn't be able to build anything within a chroot because it needs to create its own chroot.
