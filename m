From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalapack: switch to openblas and add test
Date: Sat, 27 Oct 2018 02:15:55 +0000
Message-ID: <49199.c433583147@nixpkgs.nixlore.dev>
In-Reply-To: <49199@nixpkgs.nixlore.dev>
References: <49199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49199#issuecomment-433583147
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forsee that we are going to want to add an mkl derivation to this as well. Could you change `openblasCompat` to `blas` and supply `blas=openblasCompat` similar to how it is done with `numpy` in python? Not sure if this is the recommended way but I am sure that we will want to allow several blas implementations
