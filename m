From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandas: don't run tests on aarch64
Date: Mon, 26 Nov 2018 02:19:21 +0000
Message-ID: <51054.r178115554@nixpkgs.nixlore.dev>
In-Reply-To: <51054@nixpkgs.nixlore.dev>
References: <51054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51054#pullrequestreview-178115554
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems to be the right decision. The `pandas` build on `aarch64` is broken for a while: https://hydra.nixos.org/job/nixos/unstable-aarch64/nixpkgs.python27Packages.pandas.aarch64-linux

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
