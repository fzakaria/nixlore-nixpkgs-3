From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.scikitlearn build broken
Date: Thu, 20 Jun 2019 15:11:02 +0000
Message-ID: <63573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63573
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The testsuite of scikitlearn on python3 was broken by the scipy 1.3.0 update in 1fcf121b62f11b5171e030ca59c722a28ff4f6a3. It fails with the same error that was reported [here](https://github.com/scikit-learn/scikit-learn/issues/13868). It doesn't fail on python2 since we still used scipy 1.2.1 there.

CC @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63573
