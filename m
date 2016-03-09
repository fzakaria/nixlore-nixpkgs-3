From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious downloads/NixOS manual rebuilds during rebuild-switch on trivial changes
Date: Wed, 09 Mar 2016 19:55:43 +0000
Message-ID: <10490.c194476914@nixpkgs.nixlore.dev>
In-Reply-To: <10490@nixpkgs.nixlore.dev>
References: <10490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10490#issuecomment-194476914
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also confirm this. One of unpleasant consequences is that `nixos-help` and thus the system path gets rebuilt, which can be quite an I/O hit.
