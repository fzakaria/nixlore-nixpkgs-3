From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tempita is broken
Date: Tue, 04 Feb 2020 10:05:14 +0000
Message-ID: <79207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79207
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[Source git repo](https://github.com/gjhiggins/tempita) for the current derivation was removed living the derivation broken. Now you will get a 404 error each time you try to build this derivation.

**To Reproduce**
Steps to reproduce the behavior:
1. Build tempita derivation.

**Expected behavior**
Tempita should be built.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(juan_pablo_gomez): `"nixpkgs-20.03pre207234.ec29bb50bf4"`
 - nixpkgs: `/Users/juan_pablo_gomez/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79207
