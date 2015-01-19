From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't download cache info from cache.nixos.org
Date: Mon, 19 Jan 2015 13:59:18 +0000
Message-ID: <5349.c70495627@nixpkgs.nixlore.dev>
In-Reply-To: <5349@nixpkgs.nixlore.dev>
References: <5349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5349#issuecomment-70495627
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aherrmann If you install Nix using the binary tarball (i.e. by running `curl https://nixos.org/nix/install | sh`) then the cacert package will be installed automatically.

Does openSUSE have `/etc/ssl` or `/etc/pki`?
