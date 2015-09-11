From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libao: enable libcap only on Linux
Date: Fri, 11 Sep 2015 12:56:02 +0000
Message-ID: <9794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9794
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu 
libcap is not compatible with Darwin.
Tested on OS X 10.10.4 (i.e. sox is working).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9794
base-commit: d89912cbdb0c92a1440fbdc8ca69fdbeb49388be
