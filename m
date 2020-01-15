From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross compiler fails to build
Date: Wed, 15 Jan 2020 18:23:16 +0000
Message-ID: <77732.c574788549@nixpkgs.nixlore.dev>
In-Reply-To: <77732@nixpkgs.nixlore.dev>
References: <77732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77732#issuecomment-574788549
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to work, so this looks like a regression. See:

https://hydra.nixos.org/job/nixpkgs/cross-trunk/fuloongminipc.buildPackages.gcc.x86_64-linux

Might be from 8f729c0070ec3f78edadeaebcbd110257fe4577e. For more info we need to see what is in config.log, which will show exactly how that test failed.
