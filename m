From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/graphite-service: simplify options
Date: Fri, 05 Sep 2014 22:06:47 +0000
Message-ID: <3983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3983
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a 'services.graphite.enable' option that enables both
the carbon-cache backend and the webUI frontend. (Both sub-services can
still be disabled through their respective .enable options.)

The graphite service has so many options that I find it nice to be able
to get something working with just a .enable option.

Also extend some option documentation and add a couple of assertions.

CC: @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3983
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
