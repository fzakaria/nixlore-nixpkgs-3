From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgloader was removed without replacement
Date: Tue, 30 Oct 2018 18:43:44 +0000
Message-ID: <49478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49478
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to use pgloader but I can't.

It was partly removed in cd7bfa6f48295f361c691a7520fb122938bd2a68

### Steps to reproduce

`nix-shell -p lispPackages.pgloader`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49478
