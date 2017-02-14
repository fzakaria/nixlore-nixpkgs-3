From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl:cgi package can't be fetched
Date: Tue, 14 Feb 2017 10:40:59 +0000
Message-ID: <22784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22784
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

CGI package can't be build. Source is no more available.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix#L1560

http://www.cpan.org/authors/id/L/LE/LEEJO/

### Steps to reproduce

curl http://www.cpan.org/authors/id/L/LE/LEEJO/CGI-4.31.tar.gz  fails

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22784
