From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Firefox 27 and nss 3.15.4
Date: Thu, 06 Feb 2014 22:44:02 +0000
Message-ID: <1699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1699
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xulrunner wanted the newer version of nss

I made firefox's preConfigure cd to a subdirectory, because otherwise I saw the following message:

---
- Building directly in the main source directory is not allowed.
  *
- To build, you must run configure from a separate directory
- (referred to as an object directory).
  *
- If you are building with a mozconfig, you will need to change your
- mozconfig to point to a different object directory.
  ***

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1699
base-commit: db12d783ffd753145119c22a34ca5945e9a7a4ce
