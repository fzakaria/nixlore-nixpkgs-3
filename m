From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mercurial:_4.9.1_->_5.2.1_+_python3_?= =?utf-8?q?=F0=9F=9A=80?=
Date: Sun, 22 Dec 2019 20:48:34 +0000
Message-ID: <76126.c568301781@nixpkgs.nixlore.dev>
In-Reply-To: <76126@nixpkgs.nixlore.dev>
References: <76126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76126#issuecomment-568301781
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't object this merge. There are problems with `tortoisehg` which may be fixed in further PRs:
- tortoisehg is now slower. Startup, repo opening, any operation. I don't quite understand why. Is it because of Qt5?
- `iniparse` package isn't found at runtime. To reproduce, open File->Settings. It is not critical though
