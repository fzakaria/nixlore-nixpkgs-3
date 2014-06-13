From: "drozv" <drozv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphics module does not get compiled in ocaml
Date: Fri, 13 Jun 2014 01:45:26 +0000
Message-ID: <2922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2922
X-GitHub-Login: drozv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When ocaml is installed, the graphics module does not get installed. It gets disabled during configurePhase because the x11 libs/headers are not found.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2922
