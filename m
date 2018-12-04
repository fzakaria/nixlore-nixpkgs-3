From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove old Julia versions
Date: Tue, 04 Dec 2018 12:33:06 +0000
Message-ID: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Right now we have three different versions of julia (0.6.4, 0.7.0, 1.0.1) in nixpkgs-unstable. However, the latest arpack update broke julia-0.6.4. Are all those versions of julia required or is it possible to remove old version?

CC @7c6f434c, @rbvermaa, @garrison
### Steps to reproduce
This is the build that broke julia-0.6
https://hydra.nixos.org/build/82144097

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51506
