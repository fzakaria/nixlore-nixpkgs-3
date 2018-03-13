From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use https:// instead of svn:// or git:// when possible
Date: Tue, 13 Mar 2018 13:01:49 +0000
Message-ID: <36908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For work I have a Nix installation at a custom store location. Fetching can only be done over an http(s) proxy.

At some places in Nixpkgs we fetch over svn or git. I think we should try to use https when possible. A possible downside is performance; I've noticed fetching with subversion over https was much slower.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36908
