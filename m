From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxWrapper cannot download install_flash_player_11_linux.i386.tar.gz from any mirror
Date: Tue, 09 Dec 2014 21:25:56 +0000
Message-ID: <5275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5275
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to install:
https://github.com/NixOS/nixpkgs/blob/release-14.04/pkgs/applications/networking/browsers/firefox/wrapper.nix
I get:
trying http://fpdownload.macromedia.com/get/flashplayer/pdc/11.2.202.406/install_flash_player_11_linux.i386.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download install_flash_player_11_linux.i386.tar.gz from any mirror

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5275
