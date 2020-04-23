From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] BLAS/LAPACK fixup and expand docs
Date: Thu, 23 Apr 2020 00:11:54 +0000
Message-ID: <85799.c618103119@nixpkgs.nixlore.dev>
In-Reply-To: <85799@nixpkgs.nixlore.dev>
References: <85799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85799#issuecomment-618103119
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, managed to build through most of the scientific computing stack with `mkl` now, and also built through pandas without the `mkl` overlay to ensure no regressions there!  :+1: 

Just the one documentation fix on `LD_LIBRARY_PATH`, but otherwise this looks good to merge.
