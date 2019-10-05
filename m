From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 05 Oct 2019 22:35:07 +0000
Message-ID: <65041.c538694663@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538694663
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you link a gist/repo for me to run? CUDA-based models have been running fine on my end (so far I'm just running some probabilistic programming frameworks and haven't used the full extent of pytorch).

Also, I noticed your `platform.platform()` call references fedora -- are you running nix-on-fedora? If you aren't on NixOS, I would also verify that you are building with system-level dependencies in your shell. Perhaps double-checking https://nixos.wiki/wiki/Nvidia#CUDA and re-adjusting your PATH/LD_LIBRARY_PATH/CUDA_PATH, might be necessary.
