From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Tue, 10 Feb 2015 15:02:47 +0000
Message-ID: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[It's been deprecated since 2006](http://lwn.net/Articles/166954/) and spews errors on custom kernels. NixOS doesn't use it. Arch doesn't have it.

Any legitimate users left?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6282
base-commit: 3a31043b43be834bbfa0722d1d9ed0692bfc4c7c
