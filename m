From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Best practice: nix derivation in nixpkgs or $project/default.nix?
Date: Thu, 30 Mar 2017 09:23:29 +0000
Message-ID: <24468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24468
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: Is there a strong "best practices" for whether to put a nix derivation definition in the`nixpkgs` repo or whether to put it into the sources of the project being built as `default.nix` file that can be referenced from nixpkgs?

I know that for most packages the nix code lives in `nixpkgs` but I am not sure if this is the preferred approach or simply the pragmatic reality because most upstream projects do not have a nix expression that could be referenced.

Advice would be welcome. If it does make sense to put the expressions inside the projects being packaged then it would be great to see some examples of how to do that well too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24468
