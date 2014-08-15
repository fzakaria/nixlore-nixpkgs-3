From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /tmp/env-vars: Permission Denied
Date: Fri, 15 Aug 2014 07:24:05 +0000
Message-ID: <3604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3604
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Existing /tmp/env-vars file blocks other users to execute broken builds. Maybe it should be stored under /tmp/<user>/env-vars.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3604
