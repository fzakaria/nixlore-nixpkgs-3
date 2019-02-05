From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0 fails to build
Date: Tue, 05 Feb 2019 21:49:33 +0000
Message-ID: <54634.c460817356@nixpkgs.nixlore.dev>
In-Reply-To: <54634@nixpkgs.nixlore.dev>
References: <54634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54634#issuecomment-460817356
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused here. Running `nix-build channel:nixos-18.09 -A julia_10` works as expected and downloads the binary as stated. But installing the typical way builds the project from source. Is building from source instead of downloading the binary from the binary cache expected behavior?
