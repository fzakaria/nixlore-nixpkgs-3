From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build of a Docker image misplaces env symlink
Date: Tue, 17 Jan 2023 11:36:43 +0000
Message-ID: <34240.c1385293514@nixpkgs.nixlore.dev>
In-Reply-To: <34240@nixpkgs.nixlore.dev>
References: <34240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34240#issuecomment-1385293514
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be closed actually: http://ryantm.github.io/nixpkgs/builders/images/dockertools/#sssec-pkgs-dockerTools-helpers-usrBinEnv

This helper solves this problem: https://github.com/NixOS/nixpkgs/blob/1779a185aa03afc962e9fa2f71a7fa08118aff4f/pkgs/build-support/docker/default.nix#L788
