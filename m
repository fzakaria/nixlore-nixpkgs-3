From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops with 4.19.36 at boot
Date: Wed, 24 Apr 2019 18:09:37 +0000
Message-ID: <60126.c486364615@nixpkgs.nixlore.dev>
In-Reply-To: <60126@nixpkgs.nixlore.dev>
References: <60126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60126#issuecomment-486364615
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ambrop72, is there a way to work it around in my configuration.nix somehow?

Add the patch from my merge request to `boot.kernelPatches` (and put the patch itself in the same directory).
