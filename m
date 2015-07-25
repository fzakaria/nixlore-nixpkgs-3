From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] v4l2loopback: update 0.8.0 -> 0.9.1
Date: Sat, 25 Jul 2015 04:27:31 +0000
Message-ID: <8980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8980
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update also fixes compatibility with newer kernels. 3.18 no longer needs a patch and 4.x now builds (see hydra eval for build fails on 4.x). Built locally for 3.10, 3.12, 3.14, 3.18, 4.0 and 4.1 kernels.

Briefly tested the module on a 4.1.3 kernel.

maintainer: @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8980
base-commit: 61b3816ff260de7c5348f18e773e2de8f25a9f49
