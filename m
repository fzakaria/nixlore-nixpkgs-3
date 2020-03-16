From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Mon, 16 Mar 2020 23:06:33 +0000
Message-ID: <82051.c599797262@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-599797262
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that URL's are correct.

After running `nix-build pkgs/stdenv/linux/bootstrap-files/armv{5tel,6l,7l}.nix`:
```
% nix-build pkgs/stdenv/linux/bootstrap-files/armv{5tel,6l,7l}.nix --check
checking outputs of '/nix/store/4pqc9wnk7bl58ldsrp19bag989apycyk-bootstrap-tools.tar.xz.drv'...
checking outputs of '/nix/store/5s7769ikm3q8xj9lqnimxmykmv5skzd1-bootstrap-tools.tar.xz.drv'...
warning: rewriting hashes in '/nix/store/07z7gmwq8hp426lz3jqffkgab2jxi90l-bootstrap-tools.tar.xz'; cross fingers
checking outputs of '/nix/store/df6rmkjx6ibmnciidb1xjb8cvd2s6vsa-bootstrap-tools.tar.xz.drv'...
warning: rewriting hashes in '/nix/store/3m5jx9hphpvgyk1y4xl6briydlr79ry4-bootstrap-tools.tar.xz'; cross fingers
checking outputs of '/nix/store/3f0x83pm1czzzh3xa53sh4k6hvhsrk1r-busybox.drv'...
warning: rewriting hashes in '/nix/store/rs65pfdrqvzw6h65i2jwdxkksvp0m459-busybox'; cross fingers
checking outputs of '/nix/store/cn5zp12vp0k2bm97k6ykr84mkw43bvlh-busybox.drv'...
warning: rewriting hashes in '/nix/store/mg8nzxs7mmg6ff47fgv8i61g6m818r8g-busybox'; cross fingers
checking outputs of '/nix/store/cw8afs6r5dnbvqwf7bnc8w86pd4x756b-busybox.drv'...
warning: rewriting hashes in '/nix/store/imsbql435j383ha6q6nlwn5bmqdnaqhq-busybox'; cross fingers
warning: rewriting hashes in '/nix/store/iwd9w34aif01zrs1bxz5kcdkawkv7i0a-bootstrap-tools.tar.xz'; cross fingers
/nix/store/07z7gmwq8hp426lz3jqffkgab2jxi90l-bootstrap-tools.tar.xz
/nix/store/rs65pfdrqvzw6h65i2jwdxkksvp0m459-busybox
/nix/store/3m5jx9hphpvgyk1y4xl6briydlr79ry4-bootstrap-tools.tar.xz
/nix/store/mg8nzxs7mmg6ff47fgv8i61g6m818r8g-busybox
/nix/store/iwd9w34aif01zrs1bxz5kcdkawkv7i0a-bootstrap-tools.tar.xz
/nix/store/imsbql435j383ha6q6nlwn5bmqdnaqhq-busybox
```
