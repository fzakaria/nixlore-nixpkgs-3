From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Tue, 02 Oct 2018 16:39:58 +0000
Message-ID: <46649.c426344331@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-426344331
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on increasing the default demo VBox disk size!
Maybe 50GB would be enough, but 10G is clearly too small. I just tested the upgrade from 18.03 to 18.09beta in a demo VM and I had to `nix-collect-garbage -d` and `nix-store --optimise` to be able to nixos-rebuild in 18.09. And still I was left with 93% used space on / after the upgrade.
