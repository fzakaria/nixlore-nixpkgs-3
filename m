From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/root is not created under some circumstances and prevents profile switching
Date: Mon, 18 Jun 2018 09:48:03 +0000
Message-ID: <32406.c398001008@nixpkgs.nixlore.dev>
In-Reply-To: <32406@nixpkgs.nixlore.dev>
References: <32406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32406#issuecomment-398001008
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same, not using /dev/root however:
```
lucifer> updating GRUB 2 menu...
lucifer> Failed to get blkid info (returned 512) for / on /dev/disk/by-label/nixos at /nix/store/w0rzdivvrf2ydrwi7jzk5bnrxm75zyzc-install-grub.pl line 185.
lucifer> error: unable to activate new configuration
```

I'm not sure if you should rely on /dev/root existing BTW.
