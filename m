From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gmpy/gmpy2 disable for PyPy
Date: Fri, 28 Aug 2015 07:29:36 +0000
Message-ID: <9487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9487
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gmpy and gmpy2 are both extension modules that cannot be used with PyPy.

Also relevant for 15.09 #9471

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9487
base-commit: 7f3566da8a74bcb013503c7439d8ec9568b6d8b8
