From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeating bootup and shutdown errors in journald
Date: Wed, 16 Jul 2014 06:24:45 +0000
Message-ID: <3280.c49127988@nixpkgs.nixlore.dev>
In-Reply-To: <3280@nixpkgs.nixlore.dev>
References: <3280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3280#issuecomment-49127988
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can blacklist the i2c_piix4 module using `boot.blacklistedKernelModules`, that might solve that piix4 error.
