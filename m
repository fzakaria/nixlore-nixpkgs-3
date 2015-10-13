From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: `chktex` cannot find its configuration file
Date: Tue, 13 Oct 2015 14:39:42 +0000
Message-ID: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit the same bug as described in https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=225213. The root of the problem seems to be missing configuration file which should be placed somewhere and made accessible by `chktex`. It is used by, for example, `tex-mode` in Emacs.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10377
