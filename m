From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eclipse fails to install with "missing filename"
Date: Fri, 29 Apr 2016 11:19:02 +0000
Message-ID: <15079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15079
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my NixOS unstable system, when `eclipses.eclipse-platform` or `eclipses.eclipse-sdk` is added to `nixpkgs.config.packageOverrides` on the system configuration file, `nixos-rebuild` fails with the message

```
# nixos-rebuild switch
[...]
eclipse/readme/readme_eclipse.html
missing filename
builder for ‘/nix/store/i8lfzisbx4i6vq5z84gb9av337b3m2m0-eclipse-platform-4.5.2.drv’ failed with exit code 1
[...]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15079
