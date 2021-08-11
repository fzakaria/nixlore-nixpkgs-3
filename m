From: "pvonmoradi" <pvonmoradi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio needs some cleanup
Date: Wed, 11 Aug 2021 14:31:15 +0000
Message-ID: <38571.c896878511@nixpkgs.nixlore.dev>
In-Reply-To: <38571@nixpkgs.nixlore.dev>
References: <38571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38571#issuecomment-896878511
X-GitHub-Login: pvonmoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, platformio supports [more frameworks](https://platformio.org/frameworks) than only arduino so why is it under `pkgs/development/arduino/`?  
Maybe it is better to put it under `pkgs/development/python-modules/`? Or maybe create a `development/embedded/` dir and put `arduino/` and `platformio` and other microcontroller/embedded-design packages there?  
https://docs.platformio.org/en/latest//core/installation.html#installation-methods

#133653
