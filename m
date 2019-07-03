From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant is out-of-date (2.2.3 -> 2.2.5)
Date: Wed, 03 Jul 2019 12:26:25 +0000
Message-ID: <64243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64243
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm creating this issue in case anyone wants to take a look.

In the expression there is written:

```
  # NOTE: bumping the version and updating the hash is insufficient;
  # you must use bundix to generate a new gemset.nix in the Vagrant source.
```

I've already used bundix to update a gem, but I don't see a Gemfile in the vagrant folder (only a gemset.nix), so I'm lost 😔

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64243
