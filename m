From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frameworks: GL is undefined
Date: Thu, 14 Apr 2016 21:32:55 +0000
Message-ID: <14706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14706
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `GLUT` framework is currently a Nix evaluation error as `GL` is undefined.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14706
base-commit: 88c0ac1f024ed7f003f55b115774ccc983b8c266
