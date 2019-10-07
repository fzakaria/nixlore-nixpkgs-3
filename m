From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "relevant release notes" tool
Date: Mon, 07 Oct 2019 12:14:57 +0000
Message-ID: <70619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70619
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a tool that can determine which parts of the release notes are relevant by inspecting the nixos configuration. Perhaps this could be done based on metadata in the release notes themselves (making good use of our docbook, cc @grahamc :wink: ), and culminate in a `nixos-upgrade` tool (or `nixos upgrade`, #54188).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70619
