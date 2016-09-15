From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable additional flags for secp256k1
Date: Thu, 15 Sep 2016 20:40:34 +0000
Message-ID: <18637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18637
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few more flags we should enable on `secp256k1`:
- `--enable-experimental`
- `--enable-module-schnorr`
- `--enable-module-ecdh`

(I had to add these flags for the sake of something that depends on secp256k1 - I don't remember for sure, but I think it's bitcoinj.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18637
