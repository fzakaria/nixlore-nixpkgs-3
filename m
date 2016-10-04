From: "Michael Alan Dorman" <mdorman@ironicdesign.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] melpa-packages: 2016-10-03
Date: Tue, 04 Oct 2016 12:11:08 +0000
Message-ID: <19219.patch.3b7dd001e2ca@nixpkgs.nixlore.dev>
In-Reply-To: <19219@nixpkgs.nixlore.dev>
References: <19219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19219/commits/3b7dd001e2cae30623fa9bbdc364299fbeb9be5b
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removals:
 - mmm-jinja2: repository is gone
 - salt-mode: repository is gone
 - session: removed from melpa
 - shimbun: repository server doesn't respond properly
 - w3m: repository server doesn't respond properly
 - yatex: server using insecure tls version
---
 .../editors/emacs-modes/melpa-generated.nix   | 2529 ++++++++++-------
 1 file changed, 1466 insertions(+), 1063 deletions(-)

[nixlore: this patch is 285677 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3b7dd001e2cae30623fa9bbdc364299fbeb9be5b.patch
