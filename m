From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] feh: Set the default theme explicitly to 'feh'
Date: Sat, 07 Jun 2014 12:56:42 +0000
Message-ID: <2859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2859
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feh uses argv[0] to set the default theme, because
feh is wrapped this will be .feh-wrapper. This makes
it hard to use the configuration on multiple systems
and can be confusion. Therefore the theme is explicity
set to 'feh'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2859
base-commit: 4dd5496bd427f29cffc295ad00ba47476cba303c
