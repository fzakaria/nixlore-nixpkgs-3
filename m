From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONFIG_IRQ_REMAP in default kernel configuration
Date: Fri, 05 May 2017 10:50:06 +0000
Message-ID: <6264.c299435470@nixpkgs.nixlore.dev>
In-Reply-To: <6264@nixpkgs.nixlore.dev>
References: <6264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6264#issuecomment-299435470
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this can be closed:

> $ grep IRQ_REMAP $(nix-build -A linux.configfile)      
CONFIG_IRQ_REMAP=y
