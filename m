From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python scipy: wrong tests are run
Date: Mon, 14 Dec 2015 22:15:21 +0000
Message-ID: <11720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11720
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted by @adnelson scipy uses the wrong tests. Instead of running its own test-suite, it runs that of numpy. This is because accidentally pkgName was set to `numpy` in 6c238d1d5f4da8b20ecaeb0cec32cbbbec5be5e5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11720
