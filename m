From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install "stuntrally" because of hash mismatch in dependency.
Date: Sun, 08 Mar 2015 14:57:44 +0000
Message-ID: <6712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6712
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trace:

```
[...]
output path ‘/nix/store/28z2f8xzy2i7f4cy842lr34d1m5xiaml-tracks’ should have r:sha256 hash ‘1j237dbhd1ik5mj8whbvlff5da9vzzgiskcj5nzfpw1vb1jpdjvd’, instead has ‘1614j6q1d2f69l58kkqndndvf6svcghhw8pzc2s1plf6k87h67mg’
cannot build derivation ‘/nix/store/icsqv1hyn47annjprkzqz8hbk1vgdwjp-stunt-rally-2.5.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/icsqv1hyn47annjprkzqz8hbk1vgdwjp-stunt-rally-2.5.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6712
