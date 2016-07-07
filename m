From: "amosbird" <amosbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to change all nix packages' RUNPATH to RPATH?
Date: Thu, 07 Jul 2016 03:53:24 +0000
Message-ID: <16767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16767
X-GitHub-Login: amosbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I have customized toolchains that rely on `LD_LIBRARY_PATH` while I still want to use binaries from nix-env like cmake and ninja. 

LSB Version:    :base-4.0-amd64:base-4.0-noarch:core-4.0-amd64:core-4.0-noarch:printing-4.0-amd64:printing-4.0-noarch
Distributor ID: CentOS
Description:    CentOS release 6.7 (Final)
Release:    6.7
Codename:   Final

nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16767
