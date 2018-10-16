From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchFromBitbucket: allow `leaveDotGit = true;` as in fetchFromGitHub
Date: Tue, 16 Oct 2018 07:08:28 +0000
Message-ID: <48535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48535
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I package for myself a program that expects the git subfolder. The program is hosted on bitbucket so I use fetchFromBitbucket but it doesn't allow `leaveDotGit` :'(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48535
