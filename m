From: "dermetfan" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: Implement configuration of NVIDIA Optimus via PRIME
Date: Sat, 22 Sep 2018 16:21:55 +0000
Message-ID: <42846.c423755549@nixpkgs.nixlore.dev>
In-Reply-To: <42846@nixpkgs.nixlore.dev>
References: <42846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42846#issuecomment-423755549
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschonfinkel
1. clone the nixpkgs repo
2. add [ambrop72/nixpkgs](https://github.com/ambrop72/nixpkgs) as remote
3. check out the `optimus-prime-config-master` branch
4. enable options from this PR in your `configuration.nix`
5. `nixos-rebuild switch -I nixpkgs=/path/to/your/clone`
