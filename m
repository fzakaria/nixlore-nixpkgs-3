From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Wed, 01 Jul 2020 23:53:56 +0000
Message-ID: <85074.c652701097@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-652701097
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace @Emantor I tested this on my machine and rebooted. It all worked correctly :+1: 

As suggested, I rebuilt with
```
nixos-rebuild switch -I nixpkgs=/path/to/this/pr/checked/out
```
rebooted, and was able to decrypt the drive and log into the system without incident.
