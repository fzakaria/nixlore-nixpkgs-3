From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghostscript: fix dynamic library path, fixes #11165
Date: Tue, 05 Jan 2016 15:12:27 +0000
Message-ID: <12161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12161
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, ghostscript cannot find its dynamically linked library (see #11165). A simple call to `install_name_tool` fixes the issue. @viric, please review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12161
base-commit: 4f025e02c08d6ff53784b5a18976f87c71ac8225
