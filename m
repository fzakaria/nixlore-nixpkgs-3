From: "aloiscochard" <aloiscochard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: 1 dependencies couldn't be built
Date: Wed, 11 Nov 2015 09:43:04 +0000
Message-ID: <10961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10961
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I can't upgrade neovim on `unstable` due to this 404 error:

```
trying https://github.com/neovim/libvterm/archive/v2015-02-23.tar.gz
(22) The requested URL returned error: 404 Not Found
error: cannot download libvterm-v2015-02-23-src from any mirror
builder for ‘/nix/store/3mci8f118i4r4s9rsxwaj9r6z0fcy9rl-libvterm-v2015-02-23-src.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/20bsj6m4gp2nc0c1vwf7csz87jiyy994-neovim-libvterm-2015-02-23.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/i7dr0n95536pqcc5bw01k6q6h83p2l42-nixos-help’
building path(s) ‘/nix/store/wx9rry22cblxxdqrxcm2n1lmkmybxp9s-nuke-references’
cannot build derivation ‘/nix/store/nsq514qha9cdf4jacs1mdp8ym8mrs97b-neovim-0.1.0.drv’: 1 dependencies couldn't be built
```

Any ideas how this could be fixed?

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10961
