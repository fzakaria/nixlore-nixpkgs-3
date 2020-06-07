From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Sun, 07 Jun 2020 23:32:00 +0000
Message-ID: <33940.c640296304@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-640296304
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since then, `boot.initrd.enable` was added (#80114).

It is not a replacement for the feature, but nonetheless useful in similar circumstances.
