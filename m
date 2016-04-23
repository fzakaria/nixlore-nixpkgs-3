From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] unifi, mfi: closure-size fix, relocatable data dir
Date: Sat, 23 Apr 2016 05:47:54 +0000
Message-ID: <14915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14915
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64.

By default, the data dir bind-mounts to itself. Should I change this to types.nullOr? I felt this way was better because the default value is more meaningful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14915
base-commit: 0657ddca952ea24a566e581f5c80e2172c6c6e61
