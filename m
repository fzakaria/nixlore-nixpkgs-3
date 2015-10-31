From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma widgets listed multiple times
Date: Sat, 31 Oct 2015 17:22:37 +0000
Message-ID: <10757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10757
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Plasma "Add Widgets" menu lists some widgets multiple times. The widgets are listed twice because of the new KDE wrapper system: one listing from the wrapper, and one listing for the profile-installed path. Either `kpackage` or `plasma-framework` should be patched to canonicalize paths and remove duplicate entries.

Affects Plasma 5.4.2 with Frameworks 5.15.

Waiting on #10731.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10757
