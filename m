From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.apcu: 5.1.2 -> 5.1.8 and enable tests
Date: Fri, 03 Nov 2017 01:06:30 +0000
Message-ID: <31153.c341601459@nixpkgs.nixlore.dev>
In-Reply-To: <31153@nixpkgs.nixlore.dev>
References: <31153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31153#issuecomment-341601459
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 As far as I know, this affects all the way back to 16.03 when apcu was introduced. I've been testing my development setup by deploying from Ubuntu using nixops to virtualbox, so I'm not actually sure which version is being used, although `nixos-version` in the VM is reporting `18.03pre117581.9b177399c4` and `nix-channel --list` inside the VM is reporting `16.09` and `nix-channel --list` outside the VM is using `nixpkgs-unstable`.
