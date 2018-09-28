From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitkraken build broke on .deb 404
Date: Fri, 28 Sep 2018 21:04:32 +0000
Message-ID: <47498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47498
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The .nix for Gitkraken specifies a [link](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitkraken/default.nix#L18) like https://release.gitkraken.com/linux/v4.0.2.deb, which now seems to give me a 404.

Their [download page](https://www.gitkraken.com/download) links to files like https://release.axocdn.com/linux/gitkraken-amd64.deb fwiw, but I'm not yet sure where the pinned versions might not be hosted...

### Steps to reproduce

install gitkraken using nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47498
