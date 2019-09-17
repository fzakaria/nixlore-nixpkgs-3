From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudatoolkit: add 10.1.243
Date: Tue, 17 Sep 2019 13:49:10 +0000
Message-ID: <68954.c532229310@nixpkgs.nixlore.dev>
In-Reply-To: <68954@nixpkgs.nixlore.dev>
References: <68954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68954#issuecomment-532229310
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't test Tensorflow (I have to recompile it with CUDA 10.1), but CUDA and CuBLAS seem to work well on Ubuntu 18.04 with this PR.
