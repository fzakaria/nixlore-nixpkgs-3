From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_{,_latest,_testing}_hardened: enable 32-bit emulation
Date: Sat, 07 Mar 2020 19:14:10 +0000
Message-ID: <82006.r370783744@nixpkgs.nixlore.dev>
In-Reply-To: <82006@nixpkgs.nixlore.dev>
References: <82006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82006#pullrequestreview-370783744
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Arch, Alpine hardened kernels, as well as [Subgraph OS kernel](https://github.com/subgraph/subgraph-kernel-configs/blob/master/4.9.9/subgraph_config-4.9.9_1#L783) all enable IA32 emulation. In addition, not having it enabled has caused a number of issue reports. See https://github.com/NixOS/nixpkgs/pull/81943#issuecomment-596084110.

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
