From: "jkarni" <jkarni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Matching hspec-hspec2
Date: Wed, 12 Nov 2014 12:09:01 +0000
Message-ID: <4958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4958
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    Upgraded hspec2 to 0.6.
    Upgraded hspec to 2.0.1.
    This allows (recursively) depending on hspec2 and hspec to work nicely,
    since now hspec2 is just a re-export of hspec.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4958
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
