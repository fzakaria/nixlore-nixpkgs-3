From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 14:20:57 +0000
Message-ID: <15659.c221286397@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659#issuecomment-221286397
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I'm understanding correctly, there is no modularity. The only way that nix packaging is intended to be used is from a single monolithic repo. External packageOverrides are not allowed to be used with nixos.
