From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 13 Aug 2020 09:25:51 +0000
Message-ID: <78810.c673369078@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-673369078
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to discourage good work but this PR still adds 0.5 mb nix expressions that everyone needs to download and sometimes evaluate. Even my laptop with 16 GB sometimes fail to do a local evaluation which takes 4 GB at the time - more than smaller devices (rpi4) have. @happy-river I sent you an invite for the nix-community org. We could leave some documentation in the nixpkgs itself for better visibility. Maybe we could also arrange a jobset on hydra so packages end up in the binary cache (if this is necessary).
