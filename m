From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Thu, 02 Apr 2020 21:08:11 +0000
Message-ID: <83888.c608089745@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-608089745
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will passing in a specific blas for a specific package still function due to the renaming of `-l` flags?

No, they need to use the generic name if you are using the generic "blas" or "lapack". But, you can still directly depend on openblas or mkl if you want and use the directly.
