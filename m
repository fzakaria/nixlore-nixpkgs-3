From: "libeako" <libeako@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tortoisehg : needs version upgrade 4.8 -> 4.9
Date: Mon, 20 May 2019 17:32:51 +0000
Message-ID: <61759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61759
X-GitHub-Login: libeako
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A simple version upgrade is due in package 'tortoisehg' in NixOS 19.03.

"TortoiseHg" is a front end for the "Mercurial" version manager. NixOS 19.03 uses Mercurial version (4.9), TortoiseHg version (4.8.2), but "This version of TortoiseHg requires Mercurial version 4.7.n to 4.8.n, but found 4.9", thus TortoiseHg does not work at all currently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61759
