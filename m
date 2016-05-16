From: "Mailaender" <Mailaender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openra: Fixed a typo and the website URL changed.
Date: Mon, 16 May 2016 18:46:02 +0000
Message-ID: <15504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15504
X-GitHub-Login: Mailaender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some small formal changes. I don't know anything about your package format, but you may want to use the install rules from the Makefile:

```
make prefix=$out install-all
make prefix=$out install-linux-shortcuts
make prefix=$out install-linux-mime
make prefix=$out install-linux-appdata
make prefix=$out install-man-page
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15504
base-commit: a13b69bb610651c5f0f2afed05058e50d8bb9bc1
