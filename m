From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages downgrade when using `--upgrade`
Date: Wed, 09 Sep 2015 20:10:01 +0000
Message-ID: <9758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9758
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages like rsnapshot, and gcc-wrapper point to lower versions, when performing an upgrade:

```
% nix-env --upgrade rsnapshot gcc-wrapper
upgrading ‘rsnapshot-1.4git’ to ‘rsnapshot-1.3.1’
upgrading ‘gcc-wrapper-5.2.0’ to ‘gcc-wrapper-4.9.3’
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9758
