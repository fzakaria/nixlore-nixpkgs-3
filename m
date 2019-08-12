From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LXD preseed option would be useful
Date: Mon, 12 Aug 2019 01:43:05 +0000
Message-ID: <66502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66502
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell LXD isn't very useful until initializing it. This can be done non-interactively using `lxd init --preseed` and passing the "preseed configuration" on standard input. An option to specify this as a multi-line configuration string would be useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66502
