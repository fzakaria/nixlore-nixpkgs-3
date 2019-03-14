From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelf: fix golang support
Date: Thu, 14 Mar 2019 18:49:18 +0000
Message-ID: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we would have the fix released in an official tarball and we
would pick it up in nixpkgs but since there was no new release of the
tool in the last three years, and the issue that asks to release a new
version is open for at least two years now, it's probably better to not
wait for this to happen and cherry-pick the fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57656
base-commit: 1cb7a3b519334b5d11946409edcb82da99d9b1d7
