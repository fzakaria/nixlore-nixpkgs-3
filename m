From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlite: cherry-pick stable updates to release-14.12 branch
Date: Sat, 13 Jun 2015 11:01:29 +0000
Message-ID: <8319.c111698329@nixpkgs.nixlore.dev>
In-Reply-To: <8319@nixpkgs.nixlore.dev>
References: <8319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8319#issuecomment-111698329
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh, travis fails with something unrelated:

```
error: attribute ‘interpreterName’ missing, at /nix/store/pg2x8qwja3i243qyyrldypjwgmsbw88y-nixpkgs-15.06pre63766.8e56452/nixpkgs/pkgs/development/web/nodejs/build-node-package.nix:7:16
```
