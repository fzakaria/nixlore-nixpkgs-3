From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Get rid of all `with { inherit... }` and just used `let inherit...`
Date: Thu, 30 Mar 2017 07:06:31 +0000
Message-ID: <24465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The old forms presumably predates, or were made in ignorance of, `let inherit`. This way is better style as the scoping as more lexical, something which Nix can (or might already!) take advantage of.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24465
base-commit: 0843ad10fd5cf984b36cf7e6533a518cab299af4
