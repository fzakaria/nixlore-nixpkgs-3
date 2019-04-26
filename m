From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops with 4.19.36 at boot
Date: Fri, 26 Apr 2019 19:13:49 +0000
Message-ID: <60126.c487169778@nixpkgs.nixlore.dev>
In-Reply-To: <60126@nixpkgs.nixlore.dev>
References: <60126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60126#issuecomment-487169778
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative workaround with less typing, try 5.0 kernel by adding "boot.kernelPackages = pkgs.linuxPackages_5_0;" to your configuration.nix - worked for me on XPS.
