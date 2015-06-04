From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make numpy and scipy depend on openblas
Date: Thu, 04 Jun 2015 18:44:30 +0000
Message-ID: <7996.c109003817@nixpkgs.nixlore.dev>
In-Reply-To: <7996@nixpkgs.nixlore.dev>
References: <7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7996#issuecomment-109003817
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Segfault is due to OpenBLAS using `INTERFACE64=1`, which is incompatible with reference BLAS and LAPACK. A fix is on the way (later today, probably).
