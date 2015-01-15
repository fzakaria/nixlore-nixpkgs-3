From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python.gevent broken since upgrading to Python 2.7.9
Date: Thu, 15 Jan 2015 12:33:53 +0000
Message-ID: <5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5782
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gevent/gevent/issues/477 is the upstream issue. Suggest we apply https://bazaar.launchpad.net/~ubuntu-branches/ubuntu/utopic/python-gevent/utopic/view/head:/debian/patches/sslwrap.py in the meantime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5782
