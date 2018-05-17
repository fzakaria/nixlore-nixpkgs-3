From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tomcat service: fix webapps default option
Date: Thu, 17 May 2018 11:09:09 +0000
Message-ID: <40657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40657
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package referenced in the old default value does not exist in nixpkgs.
If accepted this should also be applied to release-18.03 branch.

###### Motivation for this change
Users were confused

/cc @armin1402

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40657
base-commit: 2c91ab54c947e7b283d98da3f970a69414273348
