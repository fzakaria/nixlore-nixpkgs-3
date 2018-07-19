From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudnn*_cudatoolkit*: use public NVIDIA mirror
Date: Thu, 19 Jul 2018 20:12:48 +0000
Message-ID: <31551.c406399657@nixpkgs.nixlore.dev>
In-Reply-To: <31551@nixpkgs.nixlore.dev>
References: <31551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31551#issuecomment-406399657
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Hey sorry to ping you again, but is there a way to have Hydra build the cudnn/CUDA/tensorflowWithGpu packages but not cache the output (i.e. so it gets listed on hydra.nixos.org, but without allowing redistribution)?
