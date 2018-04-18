From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nvidia_x11 as a dependency in Theano
Date: Wed, 18 Apr 2018 21:54:56 +0000
Message-ID: <38851.c382541733@nixpkgs.nixlore.dev>
In-Reply-To: <38851@nixpkgs.nixlore.dev>
References: <38851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38851#issuecomment-382541733
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I add the possibility to build the derivation with `nvidia_x11=null`? That way `libcuda.so` should be resolved to a nvidia driver that is not installed with nixos. Following the example from `tensorflow` i'd still leave `nvidia_x11 = pkgs.linuxPackages.nvidia_x11` as a default.
