From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update flexget
Date: Fri, 09 Feb 2018 21:31:31 +0000
Message-ID: <34785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34785
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Flexget is currently broken. Per #34775, it should be updated before the next release. I did some work to update it for the current breakage, but stalled on hitting test failures.

I had to unpin a number of dependencies (which will likely change before the next nix release anyway). The functionality of `pytest-catchlog` is now built in to pytest, so `pytest-catchlog` should no longer be a build input.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34785
