From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Thu, 07 Sep 2017 20:29:13 +0000
Message-ID: <28368.c327918711@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-327918711
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou: I've learned that the conda-forge is always a good place to look for some ideas on how to best build various stuff: https://github.com/conda-forge/petsc-feedstock/blob/master/recipe/build.sh#L7
It seems they build it with: 
- openblas
- suitesparse
- mpi
