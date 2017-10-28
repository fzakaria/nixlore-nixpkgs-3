From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg.xf86inputlibinput: Split dev output
Date: Sat, 28 Oct 2017 12:08:54 +0000
Message-ID: <30888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30888
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure goes from 160M -> 42M

It builds but I haven't had time to try restarting the X server with this change yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30888
base-commit: 0d6822be2bcb3898f6686eb232a8fc0a87e97348
