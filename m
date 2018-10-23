From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy-mkl: undefined symbol: omp_get_num_procs
Date: Tue, 23 Oct 2018 21:57:25 +0000
Message-ID: <48876.c432436327@nixpkgs.nixlore.dev>
In-Reply-To: <48876@nixpkgs.nixlore.dev>
References: <48876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48876#issuecomment-432436327
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will try setting openmp in the path and see if this fixed it. If anything I wanted to raise this issue because I am sure that future people using numpy, scipy, or scikit-learn mkl will run into this problem. Should we automatically add openmp to the `LD_LIBRARY_PATH` for numpy if mkl is used?
