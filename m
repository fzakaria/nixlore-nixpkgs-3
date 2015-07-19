From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkginfo: init at 1.2.1
Date: Sun, 19 Jul 2015 11:17:18 +0000
Message-ID: <8887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8887
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test build based on unstable.

I guess we should wait with merging this until the branch off of release-15.07 happened. Also I don't know why I have to `doCheck = false;` here. Maybe some python guy can investigate?

(I need this package for an update of `khal` from 0.5.0 to 0.6.0)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8887
base-commit: d54659fe9628fc460b4b591fac84dfe4b1841231
