From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: optimus-manager GPU switching on Optimus laptops with a dual Nvidia/Intel GPU configuration
Date: Sun, 15 Sep 2019 22:13:01 +0000
Message-ID: <68849.c531603813@nixpkgs.nixlore.dev>
In-Reply-To: <68849@nixpkgs.nixlore.dev>
References: <68849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68849#issuecomment-531603813
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't be implemented, at least by me. PRIME sync and offload should cover all use cases for most NVIDIA GPUs as of this point. If the GPU is too old to support PRIME offload, at that point it might be better to use Bumblebee.
