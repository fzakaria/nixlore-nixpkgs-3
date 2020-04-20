From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy: set lapack,blas library names correctly
Date: Mon, 20 Apr 2020 21:02:25 +0000
Message-ID: <85631.c616807242@nixpkgs.nixlore.dev>
In-Reply-To: <85631@nixpkgs.nixlore.dev>
References: <85631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85631#issuecomment-616807242
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SciPy succeed on Linux too. Numpy still fails on darwin, during the install check when lapacke cannot be dlopened for some reason.
