From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A way to clean up unnecessary generations as a part of nixos-rebuild should be provided
Date: Fri, 02 Jun 2017 18:37:38 +0000
Message-ID: <26333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26333
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A way to clean up unnecessary generations should be provided as part of `nixos-rebuild`. It is trivial to forget to clean up the old generations after verifying the newest generation works for sure. Leading to woes such as the one I’ve encountered in https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-305353163. 

I think at least the following knobs should be provided:

* Only keep `N` newest generations;
* Keep the generation that was booted into this time around (specifically booted into, not currently active);
* maybe more.

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26333
