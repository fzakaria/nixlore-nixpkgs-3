From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fetch nixpkgs in restricted evaluation?
Date: Sun, 27 Aug 2017 14:49:38 +0000
Message-ID: <28613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28613
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to fetch a specific ("pinned") version of nixpkgs from within "restricted evaluation mode" i.e. running under Hydra. Is there a way to do this?

(Currently I am passing in nixpkgs as a Hydra input but I don't like that... I am building a complex nix expression that needs to use multiple specific versions of nixpkgs and I want to maintain this information inside the Nix code and not in the Hydra jobset definition.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28613
