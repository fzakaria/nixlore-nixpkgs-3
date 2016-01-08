From: "deeky666" <deeky666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpPackages: add pthreads 3.1.5
Date: Fri, 08 Jan 2016 13:39:45 +0000
Message-ID: <12236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12236
X-GitHub-Login: deeky666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`php70` does not work with `pthreads` 2.x package and requires version 3.x. This PR introduces a new `pthreads` PHP package for `3.1` branch. Additionally the correct version is automatically chosen for `pthreads` package depending on the given PHP version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12236
base-commit: aa73be3609fa219e255332b7bf81e28cd5667d9f
