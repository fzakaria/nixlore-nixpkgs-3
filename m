From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pytest: Revert "4.6.5 -> 5.1.0 in case of Python 3"
Date: Tue, 10 Sep 2019 17:47:25 +0000
Message-ID: <68436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68436
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b3ddab852a5229331553e07be6055fb015966b42. The update broke
a number of other packages, like python-blessed and python-django-extentsions,
which are dependencies of GNU Mailman.

Ping @FRidh.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68436
base-commit: 8ab501545d8ae10e51b4da0ceb3012c3ed41223c
