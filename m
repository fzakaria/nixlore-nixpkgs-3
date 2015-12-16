From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Wed, 16 Dec 2015 20:48:20 +0000
Message-ID: <11276.c165239864@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-165239864
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jb55 current implementation is `"min_power"`: https://github.com/NixOS/nixpkgs/blob/d7c0612f4bf8f92cc75a29ed6619221ace049644/nixos/modules/config/power-management.nix#L74
