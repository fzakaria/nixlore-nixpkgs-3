From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage does not handle "/"
Date: Thu, 07 Sep 2017 10:25:01 +0000
Message-ID: <20435.c327759614@nixpkgs.nixlore.dev>
In-Reply-To: <20435@nixpkgs.nixlore.dev>
References: <20435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20435#issuecomment-327759614
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wish for a fix for this issue as it has just hit me.

The example provided in the nixpkgs source does not work: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/examples.nix#L85

So in the current situation, it is not possible to pull the `nixos/nix` image ...
