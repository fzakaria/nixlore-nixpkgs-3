From: "lemmarathon" <lemmarathon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module request: distcc
Date: Tue, 26 Jun 2018 03:49:58 +0000
Message-ID: <42604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42604
X-GitHub-Login: lemmarathon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/distcc/distcc

Proposed options:
- services.distcc.enabled (bool: `false`)
- services.distcc.port (signed integer: `3632`)
- services.distcc.hosts (list of strings: `[ "127.0.0.1,cpp,lzo" "192.168.0.0/24,cpp,lzo" ]`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42604
