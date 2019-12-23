From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxd: add package options for LXC, LXD and ZFS
Date: Mon, 23 Dec 2019 18:16:24 +0000
Message-ID: <73902.c568544844@nixpkgs.nixlore.dev>
In-Reply-To: <73902@nixpkgs.nixlore.dev>
References: <73902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73902#issuecomment-568544844
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, wouldn't it be better to use packageOverrides for something like this? maybe `zfs.enableUnstable` should override pkgs.zfs?
