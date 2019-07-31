From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: Missing desktop icon
Date: Wed, 31 Jul 2019 17:32:59 +0000
Message-ID: <65678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65678
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`zoom-us` is missing its icon, because it does not appear in the source tarball.

I see a couple of options to fix:

1. Fetch the icon separately, perhaps from https://github.com/flathub/us.zoom.Zoom
2. Change the source to one of the packaged releases for another distro that includes the icon

cc @danbst 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zoom-us
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65678
