From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam: enable hardware decoding (for In-Home Streaming)
Date: Mon, 28 Mar 2016 22:18:53 +0000
Message-ID: <14278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14278
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous to this patch I was getting software decoding when I used In-Home Streaming. I had a look around and according to:

https://bbs.archlinux.org/viewtopic.php?id=187922

> It seems that the libva version Steam comes with, is not compatible anymore to the newer libva 1.4.0.

Substituting in our version of libva gives me hardware decoding!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14278
base-commit: dcae10ebdac761005c6ce3fc33ea6d958faa3bb0
