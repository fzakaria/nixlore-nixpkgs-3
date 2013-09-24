From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pytest: fix `py` not found error, add selenium
Date: Tue, 24 Sep 2013 07:01:28 +0000
Message-ID: <1005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1005
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've fixed a `pkg_resources.DistributionNotFound: py>=1.4.13dev6` error and added selenium as an optional propagated input so people can use the selenium web driver with this.

I've also fixed the `selenium` builder on darwin.

If there's a better way to get this happening, I'm happy to hear it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1005
base-commit: c6b98faa34c665f7f5221740c2c69a0319e9b369
