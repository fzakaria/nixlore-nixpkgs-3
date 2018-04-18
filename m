From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shutter: can't export screenshots
Date: Wed, 18 Apr 2018 08:49:48 +0000
Message-ID: <39103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39103
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
shutter can't export screenshots to web services such as imgur, the matching plugins take forver to load.


### Steps to reproduce
Take a screenshot, click` screenshot-> export` and try uploading image to an online service

/cc @bjornfor

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.09.git.f92f8aa (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39103
