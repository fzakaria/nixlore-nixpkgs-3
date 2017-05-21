From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam doesn't run ("libGL error: failed to load driver: swrast")
Date: Sun, 21 May 2017 03:39:18 +0000
Message-ID: <25957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25957
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> steam
cp: cannot create regular file '/home/chris/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 17.03.git.32d6569b62 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Installing breakpad exception handler for appid(steam)/version(1493162727)
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```

NixOS 17.03

Hardware:
- Intel NUC NUC6i7KYK
- Intel Iris Pro Graphics 580

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25957
