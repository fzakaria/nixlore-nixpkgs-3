From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_enchant:_2.2.4_=E2=86=92_2.2.5?=
Date: Tue, 03 Sep 2019 10:36:26 +0000
Message-ID: <67928.c527403283@nixpkgs.nixlore.dev>
In-Reply-To: <67928@nixpkgs.nixlore.dev>
References: <67928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67928#issuecomment-527403283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully tested running the checker binary:

```
nix-env -f . -iA aspellDicts.en
nix-build -A enchant
result/bin/enchant-2 -d en_US -l README.md
nix-env -f . -e aspell-dict-en
```
