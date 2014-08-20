From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Install libnvidia-glsi, this fixes firefox and chromium for nvidia-x11
Date: Wed, 20 Aug 2014 21:21:24 +0000
Message-ID: <3699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3699
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken because of the interaction between 2015aecd44919666377af1f15a36b402624e7f76
and 477eb18d18843d91c2004f72d5377c7a5edac941, apparently the new nvidia driver needs libnvidia-glsi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3699
base-commit: facb810bcc741751856fc894477a6aa933c58b37
