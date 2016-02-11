From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libao: add dependencies for Darwin frameworks
Date: Thu, 11 Feb 2016 06:57:37 +0000
Message-ID: <12930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12930
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds CoreAudio, CoreServices, and AudioUnit as dependencies on Darwin platform. This fixes compile errors.

Tested on OS X 10.11.3.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12930
base-commit: 37e1a9c844e3b554e18ba0bf784e908481055d95
