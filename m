From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librsvg broken on darwin
Date: Wed, 08 Apr 2020 05:19:21 +0000
Message-ID: <84690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84690
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The latest channel update to `nixos-unstable` seems to have broken `librsvg` on darwin.

See my build output here:
https://github.com/kylesferrazza/nix/runs/569661756?check_suite_focus=true#step:5:643

Hydra job:
https://hydra.nixos.org/job/nixpkgs/trunk/librsvg.x86_64-darwin

Maintainer information:
```yaml
attribute:
- librsvg
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84690
