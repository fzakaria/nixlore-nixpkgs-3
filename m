From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runInLinuxVM combined with runCommand fails
Date: Thu, 29 Jan 2026 22:06:25 +0000
Message-ID: <16742.c3820680518@nixpkgs.nixlore.dev>
In-Reply-To: <16742@nixpkgs.nixlore.dev>
References: <16742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16742#issuecomment-3820680518
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also encountered with this error with podman+nix/nixos container. But, after leaving "nix develop"/shell and rebooting the container the issue is gone. It comes back if I enter the nix shell and try to build a static rust package.
