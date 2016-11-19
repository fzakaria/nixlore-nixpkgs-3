From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No such file or directory for dependency
Date: Sat, 19 Nov 2016 15:03:07 +0000
Message-ID: <20555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20555
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I am trying to install `nodejs` (but I suspect it has nothing to do with the specific package, it worked a couple of days ago).
I had it installed earlier this week, then `nix-env -e nodejs` it.

It complains like so:

```
$ nix-env -i nodejs
installing ‘nodejs-7.1.0’
error: opening file ‘/nix/store/aycnxxa2x81y4wjvlq4q08jmk11szrj4-python2.7-gyp-2015-06-11.drv’: No such file or directory
```

Should it not fetch gyp if it is not available? Did something corrupt?

### Steps to reproduce
- `nix-env -i nodejs`

## Technical details

* System: 17.03pre95909.b69f568 (Gorilla)
* Nix version: nix-env (Nix) 1.11..4
* Nixpkgs version: "17.03pre95909.b69f568"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20555
