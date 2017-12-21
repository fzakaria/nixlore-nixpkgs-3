From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Thu, 21 Dec 2017 21:43:59 +0000
Message-ID: <32954.r85190772@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#pullrequestreview-85190772
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it would be better if configure patch was against `configure.ac` rather than its pre-generated artifact. Great that you handle 2.6.32 explicitly instead of just changing `__LINUX_KERNEL_VERSION` to a lower value!

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
