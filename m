From: "rupert" <rupert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Sun, 21 Aug 2016 08:29:37 +0000
Message-ID: <17372.c241245379@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-241245379
X-GitHub-Login: rupert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the [output](https://github.com/NixOS/nixpkgs/files/428741/log.txt) of `nix-store --init` with the `DYLD` environment variables set. This was on OS X 10.12 Beta (16A293a).
