From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: fix CUDA support
Date: Mon, 15 Apr 2019 18:57:04 +0000
Message-ID: <57438.c483375196@nixpkgs.nixlore.dev>
In-Reply-To: <57438@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438#issuecomment-483375196
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a nix-shell on 7d0db6af7ecc7ae2726da5b661ff9cc21a5a2764
with python36 and  pytorchWithCuda on a project,
I am getting `AssertionError: Torch not compiled with CUDA enabled`

The build on this PR fails for me at some other dependency.
