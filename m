From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Thu, 05 Jul 2018 15:20:15 +0000
Message-ID: <42977.c402758626@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402758626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42977&attempt_id=56a8e91d-1c74-4f84-b916-48a4cfc4fc64)

Attempted: ispc, llvm_6, luxcorerender

Partial log (click to expand)
```
cannot build derivation '/nix/store/sb9v4hg0xhixp69cppzykm9j7p7qyzr9-qtvirtualkeyboard-5.11.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1vmgmcd52m08my81lg7lijrlmmv6gx9c-qtwebchannel-5.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rsa0fza2ig1bbzkv9iy3gzpi71j6lv7p-qtwebsockets-5.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q0jid2kv815wijincdfv82hnpkfkmk9j-qtlocation-5.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nxij1q9q2nvbbpdqdf53hisyhpppmfnb-qtwayland-5.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/acpahwyayj8v8xaj80z7f0n98zg138f9-qtwebengine-5.11.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/dsr2lkcr6pg8mybsxwzy83g8s3g51xzj-qtwebkit-5.212-alpha-01-26-2018.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/wlgyhypbb2zw6cm664j0qah1c12zy262-qt-full-5.11.0.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/dvrj4xxjh0705h4zrlymy25pg6g50xiw-luxcorerender-2.0.drv': 9 dependencies couldn't be built
error: build of '/nix/store/458cr8am3apnh7vjj5055760vyvx8amk-ispc-1.9.2.drv', '/nix/store/8pwijfxa7zdb0ak4206h4gr171m7a99c-llvm-6.0.1.drv', '/nix/store/dvrj4xxjh0705h4zrlymy25pg6g50xiw-luxcorerender-2.0.drv' failed
```
