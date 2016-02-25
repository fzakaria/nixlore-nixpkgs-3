From: "diimpp" <diimpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Security concern] display-managers/sddm uses some fork instead of main repo as source
Date: Thu, 25 Feb 2016 19:04:52 +0000
Message-ID: <13459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13459
X-GitHub-Login: diimpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys,

I was browsing this repo and noticed, that
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/display-managers/sddm/default.nix
uses https://github.com/benjarobin/sddm/ repo instead of https://github.com/sddm/sddm

This seems to me as malicious activity attempt or just a purely handled patching process.

Regards.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13459
