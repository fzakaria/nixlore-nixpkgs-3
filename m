From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add dontUse$framework$phase to buildRustPackage and friends
Date: Tue, 06 Aug 2019 02:10:44 +0000
Message-ID: <66148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66148
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I feel like this is already a pretty established ui for some setup hooks and would be intuitive if used for `buildRustPackage` etc. and was documented. 

Should have the same effects as [nulling the phases](https://github.com/NixOS/nixpkgs/blob/257c6529b1d6feefe118e150b3ed15c9cf005aa0/pkgs/applications/networking/instant-messengers/fractal/default.nix#L83).

**Additional context**
Asking people to do this so we can use the phases from meson or just `stdenv`
and thinking it would be nice if pretty much every `build$FrameworkPackage` had this.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rustPlatform.buildRustPackage etc.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66148
