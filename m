From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve: Can't locate Nix/Config.pm in @INC (you may need to install the Nix::Config module)
Date: Wed, 16 Dec 2026 13:49:22 +0000
Message-ID: <596437.c7772910973@nixpkgs.nixlore.dev>
In-Reply-To: <596437@nixpkgs.nixlore.dev>
References: <596437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596437#issuecomment-7772910973
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build of my server on my server, as the server has itself as a cache.
Additionally I also cannot use nix-serve-ng, as a workaround, as https://github.com/NixOS/nixpkgs/issues/539200
