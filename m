From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Fri, 29 Sep 2017 17:56:08 +0000
Message-ID: <29019.c333195226@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-333195226
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had it unlock, enabled it, did `nixos-rebuild boot --upgrade && reboot` and then ran the `sudo ls /boot`.
Should the module auto-load the modules maybe?
