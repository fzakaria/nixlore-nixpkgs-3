From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.5 -> 7.2.6
Date: Sat, 26 May 2018 18:19:27 +0000
Message-ID: <41105.c392278775@nixpkgs.nixlore.dev>
In-Reply-To: <41105@nixpkgs.nixlore.dev>
References: <41105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41105#issuecomment-392278775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41105&attempt_id=d6309d7b-0133-4be0-be98-4b8e6fc4c7d3)

Attempted: php

Partial log (click to expand)
```
/nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6...
moving /nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6/sbin/* to /nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/lwq5xisxs0hy31dj3fbnl4g7jfwi72if-php-7.2.6-dev
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lwq5xisxs0hy31dj3fbnl4g7jfwi72if-php-7.2.6-dev
checking for references to /build in /nix/store/lwq5xisxs0hy31dj3fbnl4g7jfwi72if-php-7.2.6-dev...
/nix/store/0zcgw7r3qxpb3s57r29sjpn887vnaj4s-php-7.2.6
```
