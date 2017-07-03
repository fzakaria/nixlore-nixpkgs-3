From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mention nix.* config options in manual
Date: Mon, 03 Jul 2017 02:27:24 +0000
Message-ID: <27078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27078
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Settings like

```
nix.maxJobs
nix.binaryCaches
```

are the equivalents of the

```
build-max-jobs
binary-caches
```

values in `/etc/nix/nix.conf`, but the former are not documented (I could only find them by trial and error via http://nixos.org/nixos/options.html).

We should document them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27078
