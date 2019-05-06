From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to install pipenv on unstable
Date: Mon, 06 May 2019 00:53:40 +0000
Message-ID: <61027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61027
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Pipenv fails to install due to "No matching distribution found for virtualenv-clone>=0.2.5 (from pipenv==2018.11.26)"
Full output is here https://bpaste.net/show/d6941ff5a447

### Steps to reproduce
Run `nix-shell -p pipenv`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.37, NixOS, 19.09pre178260.190727db4ea (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(void): `"nixpkgs-19.09pre178484.8bc70c937b3"`
 - channels(root): `"nixos-19.09pre178260.190727db4ea, nixpkgs-19.09pre178484.8bc70c937b3"`
 - nixpkgs: `/home/void/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61027
