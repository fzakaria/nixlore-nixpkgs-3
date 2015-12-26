From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hostapd: rename extraCfg -> extraConfig, added asserts
Date: Sat, 26 Dec 2015 10:39:09 +0000
Message-ID: <11955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11955
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hostapd is the only module that uses `extraCfg` instead of `extraConfig`. I also changed the hwMode default to `g`, which should be fine because nobody has `b` hardware anymore, right?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11955
base-commit: 5a2f0541a1ff3756bae30b0115c1610222858a8f
