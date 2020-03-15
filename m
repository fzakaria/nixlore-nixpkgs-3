From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ucommon (openssl): use newer openssl
Date: Sun, 15 Mar 2020 22:01:12 +0000
Message-ID: <82688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82688
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ucommon is currently using a vulnerable version for the openssl variant
It's needed for the twinkle package

Building it with the latest openssl version causes a build error.
It would propably need to be patched.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82688
