From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cjdns: update from 20140919 20140922
Date: Tue, 23 Sep 2014 18:18:28 +0000
Message-ID: <4240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4240
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package installs to .../bin
fix service module to look in .../bin

I messed up and forgot that I replaced 'cp $out/sbin' with installBin in the package, and that broke the service.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4240
base-commit: 574c2dd3a028865e2042b43b0422c9501f3b9154
