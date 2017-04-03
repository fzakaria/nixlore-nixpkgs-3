From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: is it OK to run "nixos-rebuild switch" during a dd disk dump?
Date: Mon, 03 Apr 2017 19:34:40 +0000
Message-ID: <24603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24603
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a disk dump running and curious if I should wait for it to complete before running nixos-rebuild switch or if it will remain unaffected and is OK to do so.  The dd is from one drive to another, neither is mounted or being used by nixos.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24603
