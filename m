From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Wed, 20 Nov 2019 17:35:05 +0000
Message-ID: <67257.c556149268@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-556149268
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nixos-unstable` I am able to use GPUs (nvidia) with `tensorflowWithCuda`. 

I do use a customized build of tensorflowWithCuda and jupyter service but I don't think those should matter. Copied here in case:

* https://github.com/coreyoconnor/nix_configs/blob/master/nixpkgs-config/overlays/tensorderp.nix#L19
* https://github.com/coreyoconnor/nix_configs/blob/master/tensorderp.nix
