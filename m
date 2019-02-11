From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv7l images are unable to run nixos-rebuild, nix, etc.
Date: Mon, 11 Feb 2019 02:08:01 +0000
Message-ID: <51798.c462203869@nixpkgs.nixlore.dev>
In-Reply-To: <51798@nixpkgs.nixlore.dev>
References: <51798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51798#issuecomment-462203869
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, I think I am hitting this. It wedges up here (for me) every time:
```
building '/nix/store/j4z5c8afgxclbdidfs5a9gpfvk7byjws-bootstrap-tools.tar.xz.drv'...
fixed-output derivation produced path '/nix/store/qdrjfapishmpp5f5i8dq22aynwrcl7aj-bootstrap-tools.tar.xz' with sha256 hash '1ndnr0lp0qzdkf6p7zp64hg7l2msgjpyqcmyq25y256h3ipinqy2' instead of the expected hash '05ayki2kak3i5lw97qidd5h9jv00dmlhx9h7l771bj331yamyqdn'
cannot build derivation '/nix/store/wlmx3k9zdqc57r3w7wc3nd65zdc5x2ry-bootstrap-tools.drv': 1 dependencies couldn't be built
```
Could this be worked around using an older arm7 image? Might you have one laying around, @dezgeg?
