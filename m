From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild pollutes current directory with "result" symlink
Date: Fri, 29 Jan 2016 09:57:50 +0000
Message-ID: <12665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12665
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild boot` creates a symlink like

```
 lrwxrwxrwx 1 root   root    85 Jan 29 10:53 result -> /nix/store/afv0nbqkx5iii9i4k278a0bsdrhbz7m3-nixos-system-mobile-16.03pre75806.77f8f35
```

in the current directory. The NixOS version is 16.03pre75806.77f8f35 (current `unstable` channel).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12665
