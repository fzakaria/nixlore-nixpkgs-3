From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: improve unit script drv naming
Date: Wed, 08 Aug 2018 10:57:42 +0000
Message-ID: <43534.c411367478@nixpkgs.nixlore.dev>
In-Reply-To: <43534@nixpkgs.nixlore.dev>
References: <43534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43534#issuecomment-411367478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43534&attempt_id=ef963aee-7cef-4a89-8910-597eebd86ff8)

Attempted: tests.openldap, tests.firewall, tests.opensmtpd, tests.taskserver, tests.boot, tests.peerflix

The following builds were skipped because they don't evaluate on aarch64-linux: tests.gocd-server, tests.munin, tests.flannel, tests.initrd-network

Partial log (click to expand)
```
building '/nix/store/1203g3jf2gsdb62ymz4lnjax4lgr3z1s-unit-nixos-upgrade.service.drv'...
building '/nix/store/5i7kiprwh9k2lp3hfdxah03py22x7id4-unit-nscd.service.drv'...
building '/nix/store/877psgdklhbn9aidi8dv44wq2paczlha-unit-nscd.service.drv'...
building '/nix/store/kizz7sv22pbnvzrg18fydak9b91p0p7i-unit-nscd.service.drv'...
building '/nix/store/wqpg2kgwv0b2965hwaq2y512ww417il8-unit-nscd.service.drv'...
building '/nix/store/zxw3w1bi8c57rq0wygycs5f1p1b745fm-unit-nscd.service.drv'...
building '/nix/store/b7p7n58y4bv4j7fv3axl8vclakrshvpm-unit-post-resume.service.drv'...
building '/nix/store/v5bjbj00n9651b5y3vg9629z5pq414cl-unit-post-resume.service.drv'...
error (ignored): aborting transaction: SQL logic error (in '/nix/var/nix/db/db.sqlite')
error: writing to file: No space left on device
```
