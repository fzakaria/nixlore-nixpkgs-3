From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdma-core: 24.0 -> 25.0
Date: Fri, 09 Aug 2019 16:19:45 +0000
Message-ID: <66380.r273236572@nixpkgs.nixlore.dev>
In-Reply-To: <66380@nixpkgs.nixlore.dev>
References: <66380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66380#pullrequestreview-273236572
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked that all the old infiniband-diags binaries/scripts are now in rdma-core, per `diff <(ls /nix/store/rihfdy6kab3z1gck77pz166xl0zbzkla-infiniband-diags-2.2.0/bin/) <(ls /nix/store/l9n02jcsg8xfcy8l3998684kmjaw6nhh-rdma-core-25.0/bin/)`

Reviewed-by: aij <aij@users.noreply.github.com>
