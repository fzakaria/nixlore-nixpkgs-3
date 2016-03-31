From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube-dl is broken
Date: Thu, 31 Mar 2016 13:46:12 +0000
Message-ID: <14341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14341
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: `Linux thinkpad 4.4.6 #1-NixOS SMP Wed Mar 16 15:43:17 UTC 2016 x86_64 GNU/Linux`
- System: `16.09pre79453.32b7b00 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre79453.32b7b00`
## Describe your issue here
```
$ nix-env -iA nixos.pypyPackages.youtube-dl
...
$ youtube-dl 
Traceback (most recent call last):
  File "/nix/store/jdy43y0jhl0saq0vbimbvw1bgiks18zk-pypy4.0-youtube-dl-2016.01.01/bin/..youtube-dl-wrapped-wrapped", line 8, in <module>
    from youtube_dl import main
ImportError: No module named youtube_dl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14341
