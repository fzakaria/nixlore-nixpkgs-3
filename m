From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Thu, 27 Sep 2018 14:57:24 +0000
Message-ID: <47411.c425124974@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-425124974
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc It would be nice to add a basic test (build and run a layered image) in `nixos/test/docker-tools.nix`. Otherwise, LGTM.

@vdemeester Docker cannot, but Skopeo can convert a OCI image to a Docker image! I already tried a bit to use Buildah to build an image instead of our shell scripts, but still wip...
