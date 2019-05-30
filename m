From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iperf manpage missing
Date: Thu, 30 May 2019 12:33:30 +0000
Message-ID: <62255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62255
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

iperf has a manpage according to https://linux.die.net/man/1/iperf, but it’s not in the nix package.

### Steps to reproduce

```
nix-shell -p iperf --run 'man iperf'
```

cc @fpletz as maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62255
