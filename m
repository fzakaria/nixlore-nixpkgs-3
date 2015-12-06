From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gpaste:_3.16.3_=E2=86=92_3.18.2?=
Date: Sun, 06 Dec 2015 08:43:23 +0000
Message-ID: <11468.c162287411@nixpkgs.nixlore.dev>
In-Reply-To: <11468@nixpkgs.nixlore.dev>
References: <11468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11468#issuecomment-162287411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe, the diff really is slightly confusing

``` diff
-  version = "${gnome3.version}.3";
+  version = "${gnome3.version}.2";
```

hiding that `gnome3.version` has been changed somewhere in the meantime.
