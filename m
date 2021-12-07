From: "ashkan-leo" <ashkan-leo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorchWithCuda does not install with CUDA
Date: Tue, 07 Dec 2021 16:56:38 +0000
Message-ID: <69424.c988105358@nixpkgs.nixlore.dev>
In-Reply-To: <69424@nixpkgs.nixlore.dev>
References: <69424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69424#issuecomment-988105358
X-GitHub-Login: ashkan-leo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the same issue. When I install Pytorch with CUDA, `torch.cuda.is_available()` returns False.
