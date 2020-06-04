From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add option to disable initrd
Date: Thu, 04 Jun 2020 10:38:42 +0000
Message-ID: <80114.c638768868@nixpkgs.nixlore.dev>
In-Reply-To: <80114@nixpkgs.nixlore.dev>
References: <80114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80114#issuecomment-638768868
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* When I try to do this in nixops, the evaluation fails at https://github.com/NixOS/nixpkgs/blob/fac1d3c4a7321cf068d2677c948f3987086e10e0/nixos/modules/system/activation/top-level.nix#L29. A few lines ahead there's a check for isContainer
* How about adding a little explanation about the option, like `In order to use this, all the modules necessary to mount the root disk need to be compiled into the kernel`
