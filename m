From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.initrd.luks: remove x86_64/i586 AES modules
Date: Wed, 06 May 2020 15:34:34 +0000
Message-ID: <85074.c624721856@nixpkgs.nixlore.dev>
In-Reply-To: <85074@nixpkgs.nixlore.dev>
References: <85074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85074#issuecomment-624721856
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Emantor Here's my attempt at a minimal reproducible config:
https://github.com/ivanbrennan/nixbox/tree/19730f0ad57531451093ae2dea4dde694b30a31e

I built a vm with it and was able to get to the login prompt. I imagine hardware-configuration.nix would require some changes to run on a different machine (e.g. device ids).
