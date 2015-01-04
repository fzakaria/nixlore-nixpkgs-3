From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS base images seem awfully big
Date: Sun, 04 Jan 2015 21:39:50 +0000
Message-ID: <5581.c68650319@nixpkgs.nixlore.dev>
In-Reply-To: <5581@nixpkgs.nixlore.dev>
References: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68650319
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python is required to generate boot entries on UEFI/gummiboot machines:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/gummiboot/gummiboot-builder.py

## 

  Jascha Geerds
  jg@ekby.de
