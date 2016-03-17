From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libibverbs: added mlx4 and mthca userspace driver plugins
Date: Thu, 17 Mar 2016 18:32:14 +0000
Message-ID: <13968.c198021913@nixpkgs.nixlore.dev>
In-Reply-To: <13968@nixpkgs.nixlore.dev>
References: <13968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13968#issuecomment-198021913
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, able to reproduce the error with nox-review:
`accelio-v1.5-src/src/kernel/transport/rdma/xio_rdma_datapath.c:1292:7: error: 'IB_WC_FAST_REG_MR' undeclared (first use in this function)`
