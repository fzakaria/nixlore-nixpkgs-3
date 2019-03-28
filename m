From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloud-utils includes qemu; package qemu-utils?
Date: Thu, 28 Mar 2019 03:25:58 +0000
Message-ID: <58469.c477432644@nixpkgs.nixlore.dev>
In-Reply-To: <58469@nixpkgs.nixlore.dev>
References: <58469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58469#issuecomment-477432644
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On first impression, it looks like a sizeable reduction for images that include `cloud-init`:

```
595M     /nix/store/nmn798kahfqf47d4j6zfqwvy7m678hd0-digital-ocean-image
331M     /nix/store/kvq58qn9iqgpgr4v3dq9vk5zd05jz2ml-digital-ocean-image
```
