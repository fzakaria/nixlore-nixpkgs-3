From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'nix-generate-from-cpan Guard' fails
Date: Tue, 16 Jul 2013 10:49:01 +0000
Message-ID: <761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/761
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-generate-from-cpan Guard
attribute name: Guard
module: Guard
version: 1.022
package: Guard-1.022.tar.gz (Guard-1.022, Guard)
path: authors/id/M/ML/MLEHMANN
downloaded to: /home/ollie/.cpanplus/authors/id/M/ML/MLEHMANN/Guard-1.022.tar.gz
sha-256: 35f1ba97f19a5029ecd1eba94399259592e359e0f5686aef6e758496484a5869
unpacked to: /home/ollie/.cpanplus/5.16.2/build/Guard-1.022
hash- or arrayref expected (not a simple scalar, use allow_nonref to allow this) at /nix/store/mnx7ac4x2izbq7vma9jgvyg3mb6ybl8q-nix-generate-from-cpan-1/bin/.nix-generate-from-cpan-wrapped line 56.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/761
