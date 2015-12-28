From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] diffoscope: 29 -> 44
Date: Mon, 28 Dec 2015 00:32:44 +0000
Message-ID: <11992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11992
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant changes:
- Python version switched to Python 3
- ssdeep library got replaced with tlsh
- the 'magic' Python package got replaced with a different one
- Minor build system improvements == less work for us

In total the changes are fairly large and I'm not terribly familiar with Python packaging, so maybe @domenkozar could have a quick look?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11992
base-commit: 71e0a6ae4f9fc7854dec82d23ae5107714d58772
