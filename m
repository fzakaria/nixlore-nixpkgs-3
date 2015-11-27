From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yoshimi doesn't find it's own preset banks
Date: Fri, 27 Nov 2015 23:04:57 +0000
Message-ID: <11312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11312
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste 
The version of in [my PR](https://github.com/NixOS/nixpkgs/pull/11311) doesn't find it's own banks.
They are installed in `$out/yoshimi/banks`, which is set [here](https://github.com/NixOS/nixpkgs/pull/11311/files#diff-d63ad1e88d3d015096c9ac59ed4438cdR25)*.
The file: `$out/share/doc/yoshimi-1.3.7.1/Banks.txt` mentions:

> You no longer have the concept of a default root directory, but a current one.

I'm not sure what to make of that, and also not how to fix it, but it would be nice if yoshimi could find the preset banks it comes with.

*PS: WIthout setting this, I'm getting a "no such file or directory" error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11312
