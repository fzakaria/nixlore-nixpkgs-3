From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyp: Fix sandboxed build on stdenvDarwinPure
Date: Thu, 29 Oct 2015 15:17:55 +0000
Message-ID: <10140.c152211576@nixpkgs.nixlore.dev>
In-Reply-To: <10140@nixpkgs.nixlore.dev>
References: <10140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10140#issuecomment-152211576
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeroware No, this just replicates nodejs patch for a python package, but have you already tried sandboxed builds?

Either with `--option build-use-chroot true` or adding `build-use-chroot = true` into `/etc/nix/nix.conf`.

See https://nixos.org/wiki/Nix_on_OS_X for more information.
