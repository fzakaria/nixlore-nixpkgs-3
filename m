From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django: add a django_gis variant which patches django to properly point ...
Date: Sat, 04 Apr 2015 20:31:46 +0000
Message-ID: <7170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7170
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...at its gis libs but therefore also has them as dependencies (gdal for one can be quite big)

I'm unsure as to whether this is the best way to expose this as a package, so I'm open to ideas, but this works for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7170
base-commit: 3c771b0f558daca09dd753395fbac43ee843459c
