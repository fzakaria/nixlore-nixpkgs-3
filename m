From: "pyence" <pyence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't setup LUKS on BIOS/legacy system
Date: Mon, 10 Jun 2019 11:19:07 +0000
Message-ID: <29654.c500381880@nixpkgs.nixlore.dev>
In-Reply-To: <29654@nixpkgs.nixlore.dev>
References: <29654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29654#issuecomment-500381880
X-GitHub-Login: pyence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rnhmjoj,

I'm sure you know this by now, but, have you tried adding `boot.loader.grub.enableCryptodisk = true;` to configuration.nix?
