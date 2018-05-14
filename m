From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Mon, 14 May 2018 02:00:39 +0000
Message-ID: <31551.c388676265@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-388676265
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @orivej @grahamc
Rebased 2018-05-13

Since nox-review doesn't pick up the changes, the packages were tested with `nix-build '<nixpkgs>' -I nixpkgs=/media/manual/nixpkgs-checkout/nixpkgs --no-out-link -A cudnn_cudatoolkit7 -A cudnn_cudatoolkit75 -A cudnn6_cudatoolkit8 -A cudnn_cudatoolkit8 -A cudnn_cudatoolkit9`, which completes successfully.
