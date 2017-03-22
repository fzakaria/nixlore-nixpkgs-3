From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake default install prefix is wrong
Date: Wed, 22 Mar 2017 18:29:41 +0000
Message-ID: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
According to cmake documentation, the default installation prefix on UNIX should be ```/usr/local```, but cmake from nixpkgs uses ```/var/empty/local/```.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24215
