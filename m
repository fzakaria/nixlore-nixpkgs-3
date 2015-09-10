From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some packages have bad name/version
Date: Thu, 10 Sep 2015 10:31:18 +0000
Message-ID: <9771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9771
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running the command
```
nix-env --query --compare-versions
```
Some packages are compared with a different package.
```
openjdk-8u60b24 < 8u60b24-bootstrap.tar.xz
qemu-2.4.0 < 2.4.0-x86-only
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9771
