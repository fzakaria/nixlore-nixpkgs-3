From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Sat, 05 Jan 2019 01:07:58 +0000
Message-ID: <53307.c451613593@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-451613593
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a dependency of vim_configurable for me, I worked around it by turning off guiSupport as shown here: https://github.com/LnL7/nix-darwin/blob/master/modules/examples/lnl.nix#L404
