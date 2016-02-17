From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Wed, 17 Feb 2016 00:44:13 +0000
Message-ID: <11390.c184943231@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-184943231
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it is worth, I have NixOS running in a small farm of servers with GPGPUs / CUDA, and have found it works fine as long as the package you're running is built by nix. Here is some of my config: https://github.com/grahamc/nixos-cuda-example
