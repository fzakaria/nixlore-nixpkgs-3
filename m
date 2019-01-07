From: "TheLambdaFunction" <TheLambdaFunction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with error: Nix daemon out of memory
Date: Mon, 07 Jan 2019 15:18:56 +0000
Message-ID: <36799.c451968430@nixpkgs.nixlore.dev>
In-Reply-To: <36799@nixpkgs.nixlore.dev>
References: <36799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36799#issuecomment-451968430
X-GitHub-Login: TheLambdaFunction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I need this to be reopened.
I just encountered the same issue with NixOS 18.09 (Nix is 2.1.3). Even though I am monitoring memory usage, and it does not reach the limit. At first glance I thought 4GB of RAM + 2GB of swap was insufficient, I added another GiB of swap, still nothing
