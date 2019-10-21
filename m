From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pip2nix doesn't find pip module
Date: Mon, 21 Oct 2019 15:08:26 +0000
Message-ID: <71545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71545
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 19.09 package pip2nix throws:
ModuleNotFoundError: No module named 'pip'

Steps to reproduce the behavior:
$ nix-env --install python3.7-pip2nix-0.7.0
$ echo requests > requirements.txt
$ pip2nix generate -r requirements.txt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71545
