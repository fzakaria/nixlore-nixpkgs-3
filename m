From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cargo build yields a sha256 mismatch
Date: Tue, 30 Jun 2015 00:34:43 +0000
Message-ID: <8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8566
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using:

```
$ nix-shell -p cargo
```

I get the following:

```
output path ‘/nix/store/qmp7gabngcaqvndl5andafpvispi90mb-cargo-d814fcb’ should have r:sha256 hash ‘0sppd3x2cacmbnypcjip44amnh66lrrbwwzsbz8rqf3nq2ah496x’, instead has ‘1c9h5qiwfq0f7z9rpfkl23il4qlfm6bk97c78gk7ish6gsy9c1d7’
cannot build derivation ‘/nix/store/bcin2sfxmgjm3f8j9jxkcpykihcclj18-cargo-2015-05-13.drv’: 1 dependencies couldn't be built
```

Nix 1.9 on Ubuntu.

CC maintainer @wizeman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8566
