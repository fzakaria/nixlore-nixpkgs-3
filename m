From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.mxnet: fix build
Date: Wed, 05 Sep 2018 13:19:48 +0000
Message-ID: <46053.c418727556@nixpkgs.nixlore.dev>
In-Reply-To: <46053@nixpkgs.nixlore.dev>
References: <46053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46053#issuecomment-418727556
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 failure is in a dependency and can be igored here.
LGTM - I'm currently running nix-review to make sure there's no fallout from the graphviz bump.
