From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python applications to fix before release
Date: Fri, 09 Feb 2018 18:53:11 +0000
Message-ID: <34775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34775
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Certain Python applications keep breaking on Unstable because they pin their dependencies. This requires effort to fix each and every time. Unless someone steps up for it, it seems like a better solution to simply mark them as broken until we approach a NixOS release and the Python package set has stabilized again.

## List of packages

- flexget (https://github.com/NixOS/nixpkgs/pull/34771)
- mitmproxy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34775
