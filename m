From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild fails with "gitolite-init Fatal: fingerprinting failed for..."
Date: Sun, 12 Apr 2015 16:39:02 +0000
Message-ID: <7340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7340
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much more than this:
```
Apr 12 18:37:13 lucy gitolite-init-start[28302]: FATAL: fingerprinting failed for 'keydir/<somehash>-gitolite-admin.pub'
```
and [some stackoverflow thread](http://stackoverflow.com/questions/10736767/getting-fatal-object-is-corrupted-when-pushing-to-a-remote-repo/10744027#10744027) but I don't know how to fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7340
