From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell with python env, wrong documentation?
Date: Tue, 26 Sep 2017 22:19:22 +0000
Message-ID: <29822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29822
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

it seems that it should be possible to do 

    nix-shell -p 'python35.withPackages(ps: with ps; [ numpy toolz ])'

but [the documentation](https://github.com/NixOS/nixpkgs/blame/9d9a28f/doc/languages-frameworks/python.md#L115) is wrong, since I get this error:

    undefined variable ‘python35’ at (string):1:1

(same with python36)

## Technical details

* System: Darwin
* Nix version: 1.11.14
* Nixpkgs version: ec075b40ec5127cd1dc42601309e32254c00a993

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29822
