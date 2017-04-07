From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Possible strategy to resolve the neverending CoreFoundation purity woes on Darwin
Date: Fri, 07 Apr 2017 00:06:11 +0000
Message-ID: <24693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24693
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a placeholder until I finish writing more details, but I want to refer to it from code.

The short answer is some rpath hackery in the pure CoreFoundation and some careful hooks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24693
