From: "zopa" <zopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-cloud-sdk: Add various modules to python path
Date: Thu, 21 Jan 2016 12:24:31 +0000
Message-ID: <12521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12521
X-GitHub-Login: zopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a sequence of missing-module errors seen when calling `gcloud auth activate-service-account`.

cc @stephenmw

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12521
base-commit: 439b56d5f04ce5f655db32ce3fb119ab10e989e6
