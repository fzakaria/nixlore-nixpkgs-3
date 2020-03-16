From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers/teams: add gnome team
Date: Mon, 16 Mar 2020 02:36:44 +0000
Message-ID: <82705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`gnome3.maintainers` attribute always felt like a hack and [now](https://github.com/NixOS/nixpkgs/pull/72125) we finally have a place to put a groups of maintainers.

Also remove @lethalman, as they are no longer available.

For now, let’s just create the team, we will handle the tree-wide switch later, after we complete #81626

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82705
base-commit: dce0f4f695618e347d8ad45065d27f2b4a9cb547
