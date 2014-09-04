From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub 2 regression: nixos-rebuild switch fails to install grub (with zfs) on lvm device/s
Date: Thu, 04 Sep 2014 15:56:17 +0000
Message-ID: <3966.c54500297@nixpkgs.nixlore.dev>
In-Reply-To: <3966@nixpkgs.nixlore.dev>
References: <3966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3966#issuecomment-54500297
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is just that it looks like the wrong current working directory is being used, if you use absolute paths you are fine.
