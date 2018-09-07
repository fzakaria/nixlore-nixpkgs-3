From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 07:23:01 +0000
Message-ID: <46210.c419347820@nixpkgs.nixlore.dev>
In-Reply-To: <46210@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#issuecomment-419347820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46210&attempt_id=0918de54-9370-4b0a-a5bb-3699502d8cb0)

Attempted: way-cooler, cargo-update, cargo-download, cargo-vendor, cargo-edit, carnix

Partial log (click to expand)
```
/nix/store/4z34dd0pig96n0zchff8y1vhmxfnqk8d-rust_wc-grab-0.3.0/lib:
link: /nix/store/7aqixrjffwyj1231n2wwczmq1xy8zmbp-rust_way-cooler-0.8.0/lib/link
/nix/store/r6h3rxng3y2pyqc5qbxzqpm8ay3k5fdx-rust_wc-lock-0.2.1/lib:
link: /nix/store/7aqixrjffwyj1231n2wwczmq1xy8zmbp-rust_way-cooler-0.8.0/lib/link
/nix/store/9vdgyw0k20kpdw2digdylsiv0xs6cvba-way-cooler-with-extensions-0.8.0
/nix/store/8qm0xj2nji1xkqvfj43ijr3pgksnyhgx-cargo-update-1.5.2
/nix/store/qscp928jczwnxy1kczj1a7vd98sbnnpx-rust_cargo-download-0.1.1
/nix/store/cl5zama1y02xz3glh38rmqfad4nnr0v9-rust_cargo-vendor-0.1.13
/nix/store/2kc7svz62qrq41sybkvfv1hzvnfmrz4l-cargo-edit-0.2.0
/nix/store/z8msyy12g5pbf6g97xbldk7vzy6wpzc1-rust_carnix-0.7.2
```
