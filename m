From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spotify broken by libgcrypt upgrade
Date: Wed, 03 Jun 2015 14:25:00 +0000
Message-ID: <8156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8156
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a71f78acf71b4063be1912b8655ce53acb48f24e removed the older libgcrypt version, but the current spotify client seems to depend on libgcrypt.so.11. Pretending with libgcrypt.so.20 produces an error like: `... libgcrypt.so.11: version `GCRYPT_1.2' not found ...`

Would it be ok to keep the old library as well, or do we make no concessions on account of disgusting binary blobs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8156
