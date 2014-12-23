From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-remote-hg: fix compatibility with mercurial 3.2
Date: Tue, 23 Dec 2014 23:29:59 +0000
Message-ID: <5458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5458
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Mercurial 3.2 breaks git-remote-hg](https://github.com/felipec/git-remote-hg/issues/27). Upstream doesn't seem particularly active right now and fingolfin's fix iis pretty trivial (and works for me(tm)), so I think we should just temporarily pull it in until upstream gets around to it.

This PR switches over to fingolfin's fixed branch for now, but I can also turn it into a patch we apply to the upstream repo instead, if that's preferable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5458
base-commit: fd9d8edc51258a59a9444f7cd32f6ec7b8a8f2a9
