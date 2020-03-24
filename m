From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Tue, 24 Mar 2020 23:34:46 +0000
Message-ID: <83247.c603558957@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-603558957
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11:00 24.03.20, Jon wrote:
> ```
> [5 built (2 failed), 43 copied (2027.9 MiB), 1152.9 MiB DL]
> error: build of '/nix/store/8p4299inv57nma311vyw4b9jf8jy8pxa-env.drv' failed
> https://github.com/NixOS/nixpkgs/pull/83247
> 5 package failed to build:
> adoptopenjdk-icedtea-web firefox-esr-68-unwrapped xulrunner mozplugger slimerjs
> 
> 2 package built:
> rust-cbindgen thunderbird
> ```

That firefox package actually compiled for me. Do you have a build log?
Maybe you did run out of space in the temporary build dir?

Also I managed to build all these 5 that failed for you:

> /nix/store/lvk8g3488pamv7zmfd0d00hmncrwx9vy-adoptopenjdk-icedtea-web-1.8.3
> /nix/store/ad3v1cjhbxdwzncak8g62z4cy2glm7m2-firefox-esr-unwrapped-68.6.0esr
> /nix/store/n5bncnlq8m7qf5j6r9a7064k2fkxd89c-firefox-unwrapped-74.0
> /nix/store/pim6v44qr10y0xvcadf7ygxbxhpw4ppw-mozplugger-2.1.6
> /nix/store/88japdinxfqasm06p7358xjk43g32sjb-slimerjs-1.0.0

(xulrunner builds firefox 74)
