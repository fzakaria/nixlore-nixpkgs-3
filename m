From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage SHA256 mismatch
Date: Thu, 01 Mar 2018 07:07:02 +0000
Message-ID: <36151.c369496949@nixpkgs.nixlore.dev>
In-Reply-To: <36151@nixpkgs.nixlore.dev>
References: <36151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36151#issuecomment-369496949
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just tested and same for me:

* system: "x86_64-linux"
* multi-user?: yes
* version: nix-env (Nix) 1.11.16
* channels(root): "nixos-18.03pre129076.831ef4756e3"
* nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

So it's not a mac thing ;) If that helps
