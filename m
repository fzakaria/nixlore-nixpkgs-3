From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: add certificate package
Date: Fri, 21 Jun 2013 01:28:34 +0000
Message-ID: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done this so I can use curl to get content from sites using HTTPS without passing either `--insecure` or `--cacert` (which I can't do without modifying code when using php's curl extension). This may not be the best way to go about it, so I'm more than happy to hear your suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/659
base-commit: b38308553b00424bf859f8c60699c4a5c044f3f6
