From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmd update to 2.067.0
Date: Tue, 14 Apr 2015 08:18:49 +0000
Message-ID: <7256.c92690810@nixpkgs.nixlore.dev>
In-Reply-To: <7256@nixpkgs.nixlore.dev>
References: <7256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7256#issuecomment-92690810
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test the build locally, you can use `nix-build` or `nix-env -f .` as described in the [Nixpkgs Contributors Guide](http://nixos.org/nixpkgs/manual/#chap-quick-start). The `nox-review` utility (to be found in the `nixpkgs.nox` package) might also help.

Also, in your PR branch, please rebase on master rather than merge. Thanks.
