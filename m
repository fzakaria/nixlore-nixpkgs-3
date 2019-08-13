From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libgudev:_232_=E2=86=92_233?=
Date: Tue, 13 Aug 2019 18:14:43 +0000
Message-ID: <66570.c520947195@nixpkgs.nixlore.dev>
In-Reply-To: <66570@nixpkgs.nixlore.dev>
References: <66570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66570#issuecomment-520947195
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building a sample of dependent packages:

```
nix-build -A modemmanager
nix-build -A udisks
nix-build -A libmbim
nix-build -A libwacom
nix-build -A upower
nix-build -A libmanette
```
