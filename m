From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Thu, 21 Jan 2016 01:06:50 +0000
Message-ID: <12158.c173417938@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-173417938
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: :+1: I like the basic idea and also the structured approach, which I had in mind as well. More specifically for my own machines the idea was to have a basic kernel config and then use other NixOS options/modules to extend it using [requiredKernelConfig](https://github.com/NixOS/nixpkgs/blob/39a07cabe870fb64e972981d961a5a4b9ddbdaca/nixos/modules/system/boot/kernel.nix#L124-L140), so it would be cool to tie it in there as well :-)
