From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdrift: Crashes with Segfault at start
Date: Sat, 28 Mar 2015 19:40:32 +0000
Message-ID: <7054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7054
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And again, all I know:

```
$ vdrift
INFO: Multi-processor system detected.  Run with -multithreaded argument to enable multithreading (EXPERIMENTAL).
INFO: Starting VDrift: development-full, Revision: , O/S: Unix
INFO: Home directory: /home/m
INFO: Settings file: /home/m/.vdrift/VDrift.config (does not exist, will be created)
INFO: Data directory: /nix/store/dj55gzh4byl1b0q44zbbhxx5b765j7cd-vdrift-2012-07-22/share/games/vdrift/data
      DATA_DIR: /nix/store/dj55gzh4byl1b0q44zbbhxx5b765j7cd-vdrift-2012-07-22/share/games/vdrift/data
INFO: Temporary directory: /home/m/.vdrift/tmp
INFO: Log file: /home/m/.vdrift/log.txt
ERROR: Failed to load /home/m/.vdrift/VDrift.config
INFO: Disabling antialiasing
Segmentation fault
```

installed via `nix-env -iA` in my user environment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7054
