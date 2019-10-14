From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: 1.15.4 -> 1.16.3
Date: Mon, 14 Oct 2019 09:42:06 +0000
Message-ID: <70905.c541581161@nixpkgs.nixlore.dev>
In-Reply-To: <70905@nixpkgs.nixlore.dev>
References: <70905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70905#issuecomment-541581161
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible that this:
https://github.com/NixOS/nixpkgs/blob/da20b8a7f6003c0acaddc346412fc218e1952cd8/nixos/modules/services/cluster/kubernetes/kubelet.nix#L304-L305

has to be `cfg.clusterDomain` instead of just `domain`, right?
