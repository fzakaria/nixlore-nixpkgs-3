From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Finding the right libcuda.so in the LD_LIBRARY_PATH when running Tensorflow with CUDA in Docker
Date: Wed, 29 Aug 2018 07:51:28 +0000
Message-ID: <45734.c416859616@nixpkgs.nixlore.dev>
In-Reply-To: <45734@nixpkgs.nixlore.dev>
References: <45734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45734#issuecomment-416859616
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp According to https://docs.nvidia.com/cuda/cuda-c-programming-guide/index.html#versioning-and-compatibility the CUDA drivers are backwards compatible, so although my code was bundled with 390.25, it should work with >390.25.
