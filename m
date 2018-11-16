From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Fri, 16 Nov 2018 01:35:07 +0000
Message-ID: <49807.c439251568@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-439251568
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is ready for merge. Was checked with `nix-review`. Only `python36Packges.ansible-kernel` does not build. This package will build once `ansible` is given python 3 support in https://github.com/NixOS/nixpkgs/pull/49764.
