From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Users can't run "nix-collect-garbage -d" any more
Date: Sun, 08 Feb 2015 21:28:26 +0000
Message-ID: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used to be able to run `nix-collect-garbage -d` as a normal user, but now I get this error message when I try:

```
[simons@latitude:~]$ nix-collect-garbage -d
removing old generations of profile /nix/var/nix/profiles/default
error: opening lock file ‘/nix/var/nix/profiles/default.lock’: Permission denied
Died at /run/current-system/sw/bin/nix-collect-garbage line 43.
```

I'm running NixOS 15.05pre57108.96d6344 (Dingo).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6244
