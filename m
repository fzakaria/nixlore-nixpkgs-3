From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] melpa-packages: 2017-04-17
Date: Tue, 18 Apr 2017 00:38:04 +0000
Message-ID: <24979.patch.0e5d43d8f10b@nixpkgs.nixlore.dev>
In-Reply-To: <24979@nixpkgs.nixlore.dev>
References: <24979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24979/commits/0e5d43d8f10b449b55a13062c7089773b59948cd
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
 - coati: renamed to sourcetrail
 - fuel: git repo not accessible
 - jade: renamed to indium
 - matrix-client: package removed from melpa
---
 .../editors/emacs-modes/melpa-generated.nix   | 2905 +++++++++--------
 1 file changed, 1590 insertions(+), 1315 deletions(-)

[nixlore: this patch is 390324 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0e5d43d8f10b449b55a13062c7089773b59948cd.patch
