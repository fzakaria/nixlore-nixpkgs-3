From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.gevent: works just fine on Darwin
Date: Sat, 29 Aug 2015 20:51:09 +0000
Message-ID: <9537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9537
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #8569, #7275, and #5782. Obviates #8730. As asserted by
@lethalman and observed by @aflatter and @ecyrb, this package
is currently building just fine on Darwin.

cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9537
base-commit: 26f9ea6dd5d93e8d39303c31a757c42dc602b304
