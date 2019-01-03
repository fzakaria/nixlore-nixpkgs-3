From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building emacsPackages.notmuch fails with "Failed to connect to git.notmuchmail.org port 443: Connection refused" on master
Date: Thu, 03 Jan 2019 07:28:47 +0000
Message-ID: <53279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53279
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On master, I am getting this building emacsPackages.notmuch:

```
  Initialized empty Git repository in /nix/store/pblz6q9zq36jfc03m0r95sy6m0fbxr8s-notmuch-7f726c6/.git/
  fatal: unable to access 'https://git.notmuchmail.org/git/notmuch/': Failed to connect to git.notmuchmail.org port 443: Connection refused
  fatal: unable to access 'https://git.notmuchmail.org/git/notmuch/': Failed to connect to git.notmuchmail.org port 443: Connection refused
  Unable to checkout 7f726c6e87517eb9c84119a1c5e3a63bfaaa49f6 from https://git.notmuchmail.org/git/notmuch.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53279
