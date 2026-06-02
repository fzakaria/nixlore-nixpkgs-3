From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both efiInstallAsRemovable and canTouchEfiVariables
Date: Tue, 02 Jun 2026 00:40:40 +0000
Message-ID: <62585.c4597666556@nixpkgs.nixlore.dev>
In-Reply-To: <62585@nixpkgs.nixlore.dev>
References: <62585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62585#issuecomment-4597666556
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get broken system by using both with limine secureboot
```sh
boot.loader.limine.efiInstallAsRemovable = true;
boot.loader.limine.secureBoot = true;
boot.loader.efi.canTouchEfiVariables = true;
```
