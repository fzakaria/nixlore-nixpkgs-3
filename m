From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-apcu 5.1.2 segfault
Date: Mon, 23 Oct 2017 18:33:07 +0000
Message-ID: <30734.c338754678@nixpkgs.nixlore.dev>
In-Reply-To: <30734@nixpkgs.nixlore.dev>
References: <30734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30734#issuecomment-338754678
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't matter that much and probably belongs in another issue about buildPecl, but extensions that install headers don't install to the right path:

```
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
mkdir: cannot create directory '/nix/store/8zrl4glagm1cwvhnwznrhbv2m9zgv563-php-7.1.9-dev/include/php/ext/psr': Permission denied
```
