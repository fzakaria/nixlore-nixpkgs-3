From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Fri, 22 Dec 2017 14:17:46 +0000
Message-ID: <32954.c353606465@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353606465
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: 115 `fetchpatch` invocations is useful to determine glibc patchlevel. It also properly dedupes artifacts in Nix store. Also, I don't think GitWeb supports this.
