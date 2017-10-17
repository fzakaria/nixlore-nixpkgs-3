From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package googleearth is broken
Date: Tue, 17 Oct 2017 00:43:19 +0000
Message-ID: <30491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30491
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result from trying to build `googleearth` on either unstable or 17.09:

```
output path ‘/nix/store/mn9v2kwfzri1gq1cskwbj54bz01wnkvw-google-earth-stable_current_i386.deb’ has sha256 hash ‘16y3sv6cbg71r55kqdqj30szhgnsgk17jpf6j2w7qixl3n233z1b’ when ‘0gndbxrj3kgc2dhjqwjifr3cl85hgpm695z0wi01wvwzhrjqs0l2’ was expected
cannot build derivation ‘/nix/store/fk7y8cwxljzqbkmmwmb3n85p0pr5sjnh-googleearth-7.1.4.1529.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30491
