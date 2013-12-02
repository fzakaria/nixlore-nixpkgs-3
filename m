From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix ntrack for latest libnl release
Date: Mon, 02 Dec 2013 18:21:50 +0000
Message-ID: <1319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1319
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntrack compilation was broken with libnl 3.2.21 and later. This patch fixes the build to work with the new versions of libnl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1319
base-commit: 142298495e4639ec9e193a8d6543bcc63526a2fc
