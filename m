From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bzip2 package doesn't produce libbz2.dylib on darwin
Date: Sat, 21 Feb 2015 23:42:40 +0000
Message-ID: <6504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6504
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fairly easy to fix, but I noticed that bzip2 has some unusual custom builder stuff going on and I wanted to see if anyone knew what was going on there before I went and changed it. Is there a reason we don't go with the usual `configure && make && make install` in that package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6504
