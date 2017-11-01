From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 20:02:45 +0000
Message-ID: <22211.c341223274@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341223274
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS appears to have inserted an ad hoc workaround in a module that uses cloud-utils, without actually bothering to fix the package :(

https://github.com/NixOS/nixpkgs/blob/b902a88e80a1aecf403e66ea43ec24688702dcec/nixos/modules/virtualisation/grow-partition.nix#L28-L31
