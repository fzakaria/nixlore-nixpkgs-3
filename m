From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing CUDA .pc files
Date: Fri, 31 Mar 2023 19:30:32 +0000
Message-ID: <54395.c1492490241@nixpkgs.nixlore.dev>
In-Reply-To: <54395@nixpkgs.nixlore.dev>
References: <54395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54395#issuecomment-1492490241
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new redist packages (everything under `cudaPackages` that begins with `cuda_` or `lib`) ships `.pc` files. There's another issue with them, we do not yet patch the FHS paths out: tracking in https://github.com/NixOS/nixpkgs/issues/224119

Didn't check the old run-file based cudatoolkit, feel free to re-open
