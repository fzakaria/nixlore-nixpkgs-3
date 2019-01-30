From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove pythonPackages.django_2_0 before 19.03 release
Date: Wed, 30 Jan 2019 14:43:29 +0000
Message-ID: <54943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54943
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.djangoproject.com/download/#supported-versions, Django 2.0 will reach EOL in April 2019, i.e. just after the release of 19.03. Better not include it in the first place.

cc @georgewhewell @lsix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54943
