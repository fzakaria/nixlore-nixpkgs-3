From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-github?
Date: Sat, 07 Jan 2017 12:05:50 +0000
Message-ID: <21732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21732
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering: Is there a `nix-prefetch-github` command somewhere?

Imaginary example:

```
$ nix-prefetch-github nixos nixpkgs 16.09
{
  owner = "nixos";
  repo = "nixpkgs";
  rev = "...";
  sha256 = "...";
}
```

Just thinking this could be very handy for automatically generating sources lists e.g. if you want to be able to address all releases of a given project. Just to avoid the busy-work of manually translating the branch/tag to a revision id and "use a fake sha256, get real sha256 from error message, copy-paste and build again" dance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21732
