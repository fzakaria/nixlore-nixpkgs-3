From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix dependency on gnused in $PATH
Date: Thu, 26 May 2016 23:36:37 +0000
Message-ID: <15737.c222024420@nixpkgs.nixlore.dev>
In-Reply-To: <15737@nixpkgs.nixlore.dev>
References: <15737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15737#issuecomment-222024420
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this assumes nothing in [amazon-grow-partition](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-grow-partition.nix) depends on `gnused`. I haven't been able to check or test this.
