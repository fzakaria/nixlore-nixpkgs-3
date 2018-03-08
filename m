From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix build is unusable
Date: Thu, 08 Mar 2018 05:34:03 +0000
Message-ID: <36489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to replace uses of `nix-build` with new `nix build`, however there are two issues with it:
1. `nix build --no-link` should print output path, otherwise there is no much purpose in this flag.
2. ~~I see no equivalent to `nix-build '<nixpkgs>'`. I.e. to use default channel without need to explicitly specify channel version.~~ It's `nix build nixpkgs.<package>`. Would be better to add this to examples, like it done for `nix run`.

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36489
