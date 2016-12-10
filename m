From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drbd is packaged incorrectly
Date: Sat, 10 Dec 2016 20:43:47 +0000
Message-ID: <21051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21051
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
% ls $(nix-build -A drbd)
lib/  nix/  tmp/
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21051
