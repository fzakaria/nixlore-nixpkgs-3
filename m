From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sat, 29 Nov 2014 14:01:18 +0000
Message-ID: <1858.c64952733@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-64952733
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this bug. In my case the HDD died for my `/mnt/nas` mount. That shouldn't stop the whole system from booting. I deploy the machine via nixops so it's quite some work to get it working if it's reverting dhcpcd.

Is there a way to tell systemd to ignore failure of a service?
