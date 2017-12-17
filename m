From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.2.3 -> 1.3.2
Date: Sun, 17 Dec 2017 04:33:07 +0000
Message-ID: <32742.r83989714@nixpkgs.nixlore.dev>
In-Reply-To: <32742@nixpkgs.nixlore.dev>
References: <32742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32742#pullrequestreview-83989714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
code.gitea.io/gitea/vendor/golang.org/x/crypto/ssh
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/charmap
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/japanese
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/korean
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/simplifiedchinese
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/traditionalchinese
code.gitea.io/gitea/vendor/golang.org/x/text/encoding/unicode
code.gitea.io/gitea/vendor/gopkg.in/testfixtures.v2
builder for '/nix/store/7324824ls821s8chqsvl4rfxyxwswc0q-gitea-1.3.2.drv' failed with exit code 48
error: build of '/nix/store/7324824ls821s8chqsvl4rfxyxwswc0q-gitea-1.3.2.drv' failed
```
