From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Fri, 21 Sep 2018 10:25:13 +0000
Message-ID: <46844.c423487135@nixpkgs.nixlore.dev>
In-Reply-To: <46844@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#issuecomment-423487135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46844&attempt_id=db9eaa77-1586-42bf-8a08-1bc8169a6f55)

Attempted: gImageReader

Partial log (click to expand)
```
copying path '/nix/store/r24a5i9zyrszx1q6ij5y2mj6k3kfrj0i-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/gml8a1sxgxygkaia61x7b59z2wn2g9z5-gtksourceview-3.24.6-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/jxfhy3jcmf43zghfan45cqnbsj9cw1l8-gtkmm-3.22.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iwpxyiwxjjbha27skfd447m1a3c5lp27-gtksourceviewmm-3.21.3' from 'https://cache.nixos.org'...
copying path '/nix/store/06wacbdw5x5z8lbp204ksax8950k2xd9-gtkspell-3.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/spz3llnzrjsb3v7miy6vfpr4f7kl02gj-gtkspellmm-3.0.5' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0nn54apwx4ybcank1hfpai9wf9xddmcxmm5bzhz5i4j63vik5qjy.nar.xz': HTTP error 200 (curl error: Stream error in the HTTP/2 framing layer); retrying in 295 ms
error 9 while decompressing xz file
cannot build derivation '/nix/store/x9yfajpq5pqwiy7rj2kkkj6akky3hfpg-gImageReader-3.2.99.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x9yfajpq5pqwiy7rj2kkkj6akky3hfpg-gImageReader-3.2.99.drv' failed
```
