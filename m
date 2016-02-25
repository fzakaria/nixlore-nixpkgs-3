From: "paspanag" <paspanag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building (and packaging) Rumprun Unikernel
Date: Thu, 25 Feb 2016 18:39:27 +0000
Message-ID: <13432.c188922589@nixpkgs.nixlore.dev>
In-Reply-To: <13432@nixpkgs.nixlore.dev>
References: <13432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13432#issuecomment-188922589
X-GitHub-Login: paspanag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha! It's painful.

So, I'm looking into it more and in Ubuntu, the netbsd-gcc resolves inttypes.h from within the rumpctrl/rump/include/ headers, in Nixos the netbsd-gcc resolves the inttypes.h from the /nix/store/

Any idea how to correct this?
