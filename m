From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mostly blank screen after x-updates merge.
Date: Sat, 20 Oct 2012 19:38:04 +0000
Message-ID: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My X display is mostly black with some noise at the top.  There is also a square of noise that follows my cursor.  It seems like input is working, because when I type my username and password, my computer starts working as if to log me in.

This happens at commit f7436a9 (when x-updates was merged) and does not happen at commit 0b592ce (just before x-updates got merged).  NixOS was at 6a9b855 and a4cad32 respectively when I tested those revisions.

More information forthcoming.  (I have an AMD graphics card; I will look up the details.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163
