From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix to use lightweight cabal2nix?
Date: Thu, 24 Jan 2019 20:20:37 +0000
Message-ID: <54551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54551
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not completely sure, but apparently `callCabal2nix` executes "full" version of `cabal2nix` which depends on git, mercurial, python, etc. This is not necessary because we run it on a local package.

Perhaps, we could save some time and storage, and avoid unrelated build failures, if a bare version of `cabal2nix` were used?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54551
