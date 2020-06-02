From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel versions 4.4 and 4.10 don't build on nixos-unstable Aarch64
Date: Tue, 02 Jun 2020 15:48:35 +0000
Message-ID: <64916.c637639158@nixpkgs.nixlore.dev>
In-Reply-To: <64916@nixpkgs.nixlore.dev>
References: <64916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64916#issuecomment-637639158
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this specific issue, are there any disadvantages to including your patch in nixpkgs and applying it to the kernel versions which require it? As far as I can tell, armv8-a is currently the only aarch64 architecture, so assuming all aarch64 cpus are armv8-a is acceptable (and any hypothetical future cpus of a different aarch64 architecture are unlikely to work with older kernels anyway).
