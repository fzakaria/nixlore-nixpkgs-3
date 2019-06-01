From: "paolino" <paolino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcid is not working
Date: Sat, 01 Jun 2019 10:03:10 +0000
Message-ID: <62375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62375
X-GitHub-Login: paolino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

in a fresh project with at least one compilation error, running ghcid I get

*ghcid: fd:16: hGetLine: invalid argument (invalid byte sequence)*

using stack-compiled (whatever version or packaging) ghcid from lts-13.23, the command  works fine

### Steps to reproduce

stack new test
cd test
echo "foo" > src/Lib.hs
ghcid

## Technical details


 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.11.6.el7.x86_64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(developer): `"nixpkgs-19.09pre181045.61f0936d1cd"`
 - nixpkgs: `/home/developer/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62375
