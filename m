From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoice2data: init at 0.2.93
Date: Wed, 30 May 2018 23:28:47 +0000
Message-ID: <41256.c393351737@nixpkgs.nixlore.dev>
In-Reply-To: <41256@nixpkgs.nixlore.dev>
References: <41256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41256#issuecomment-393351737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41256&attempt_id=acfcb522-8eaa-4c00-b2a0-132e0b168f6c)

Attempted: invoice2data

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev
/nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev/bin/Magick-config: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/885yaqz00bddsca78khdqsgbsa1xmb9h-imagemagick-6.9.9-34-dev/bin/Wand-config: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/9lbfiw8v2zcl1mlhz6mn3vi46j2i477s-imagemagick-6.9.9-34-doc
cannot build derivation '/nix/store/3vkrqpavp2sp7mvc1mx8vqh0iz1ws885-python3.6-invoice2data-0.2.93.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3vkrqpavp2sp7mvc1mx8vqh0iz1ws885-python3.6-invoice2data-0.2.93.drv' failed
```
