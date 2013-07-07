From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjdk: Don't statically link C++ runtime.
Date: Sun, 07 Jul 2013 22:02:10 +0000
Message-ID: <730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/730
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a build error (https://github.com/NixOS/nixpkgs/issues/707).  openjdk compiles but I haven't tested to see if it works.
Thanks to http://mail.openjdk.java.net/pipermail/build-dev/2012-January/005349.html .

I am providing this patch to you under an open source license. Because I have done this work with my own personal resources, the license you receive to my code is from me and not from my employer (Facebook).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/730
base-commit: 73183e5c709d8c2e16ccc9161fe93f6139bedc85
